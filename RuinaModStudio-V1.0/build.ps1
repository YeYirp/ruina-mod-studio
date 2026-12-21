param(
    [ValidateSet("both", "standard", "lite")][string]$Edition = "both",
    [switch]$Publish,
    [switch]$Test
)
$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest
$project = Join-Path $PSScriptRoot "src/RuinaModStudio/RuinaModStudio.csproj"
function Invoke-DotNetChecked {
    & dotnet @args
    if ($LASTEXITCODE -ne 0) { throw "dotnet failed with exit code $LASTEXITCODE" }
}
$editions = if ($Edition -eq "both") { "standard", "lite" } else { $Edition }
if ($Publish) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $dist = Join-Path $PSScriptRoot ("artifacts/" + [DateTime]::Now.ToString("yyyyMMdd-HHmmss-fff"))
    New-Item -ItemType Directory -Path $dist | Out-Null
}
foreach ($variant in $editions) {
    $config = if ($variant -eq "lite") { "Lite" } else { "Release" }
    Write-Host "Building $variant ($config)"
    Invoke-DotNetChecked build $project -c $config --nologo -v:minimal
    $dll = Join-Path $PSScriptRoot "src/RuinaModStudio/bin/$config/net10.0/RuinaModStudio.dll"
    Invoke-DotNetChecked $dll --version
    if ($Test) {
        $work = Join-Path ([IO.Path]::GetTempPath()) ("RuinaV10-" + [guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $work | Out-Null
        Write-Host "Testing in $work"
        $sample = Join-Path $work "Invitation"
        $zip = Join-Path $work "project.zip"
        $imported = Join-Path $work "imported"
        Invoke-DotNetChecked $dll --create-invitation $work Invitation TestReception cn
        Invoke-DotNetChecked $dll --validate $sample --report (Join-Path $work "report.json")
        Invoke-DotNetChecked $dll --translations-export $sample en (Join-Path $work "translation.csv")
        Invoke-DotNetChecked $dll --translations-preview $sample (Join-Path $work "translation.csv")
        Invoke-DotNetChecked $dll --backup $sample (Join-Path $work "backup.zip")
        Invoke-DotNetChecked $dll --package $sample $zip
        Invoke-DotNetChecked $dll --import $zip $imported
        Invoke-DotNetChecked $dll --validate $imported
        $testProject = Join-Path $PSScriptRoot "tests/GuiSmoke/GuiSmoke.csproj"
        Invoke-DotNetChecked build $testProject -c $config --nologo -v:minimal
        Invoke-DotNetChecked (Join-Path $PSScriptRoot "tests/GuiSmoke/bin/$config/net10.0/GuiSmoke.dll") $variant $sample
    }
    if (!$Publish) { continue }
    $folder = Join-Path $dist $variant
    Invoke-DotNetChecked publish $project -c $config -r win-x64 --self-contained true -o $folder --nologo -p:PublishSingleFile=true -p:EnableCompressionInSingleFile=true -p:DebugType=None -p:DebugSymbols=false -p:NuGetAudit=false
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot "$variant.txt") -Destination (Join-Path $folder "PORTABLE_README.txt")
    $files = @("RuinaModStudio.exe", "av_libglesv2.dll", "libHarfBuzzSharp.dll", "libonigwrap.dll", "libSkiaSharp.dll", "PORTABLE_README.txt")
    $manifest = @("ProductVersion=1.0.0", "Runtime=Self-contained", "RID=win-x64", "Executable=RuinaModStudio.exe", "Edition=$variant", "DataFormat=1", "BuildUtc=$([DateTime]::UtcNow.ToString('O'))")
    foreach ($name in $files) {
        $hash = (Get-FileHash -LiteralPath (Join-Path $folder $name) -Algorithm SHA256).Hash
        $key = if ($name -eq "RuinaModStudio.exe") { "SHA256" } else { "SHA256.$name" }
        $manifest += "$key=$hash"
    }
    Set-Content -LiteralPath (Join-Path $folder "RELEASE-MANIFEST.txt") -Value $manifest -Encoding ASCII
    if (@(Get-ChildItem -LiteralPath $folder -Force).Count -ne 7) { throw "Unexpected publish files in $folder" }
    $suffix = if ($variant -eq "lite") { "-lite" } else { "" }
    $archive = Join-Path $dist "RuinaModStudio-V1.0-win-x64$suffix-portable.zip"
    [IO.Compression.ZipFile]::CreateFromDirectory($folder, $archive)
    $digest = (Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash
    Add-Content -LiteralPath (Join-Path $dist "SHA256SUMS.txt") -Value "$digest  $([IO.Path]::GetFileName($archive))" -Encoding ASCII
    Write-Host "Created $archive"
}
