@echo off
setlocal
set PYTHONUTF8=1
set DOTNET_CLI_TELEMETRY_OPTOUT=1
echo V1.0 release reproduction from IL. Use build.cmd for C# edits.
python -B "%~dp0exact\release.py" %*
exit /b %errorlevel%
