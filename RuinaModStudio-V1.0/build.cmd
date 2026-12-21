@echo off
setlocal
echo C# development build. To reproduce V1.0 byte for byte, run build-exact.cmd.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
exit /b %errorlevel%
