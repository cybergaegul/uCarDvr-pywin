@echo off
rem uCarDvr standalone exe build - creates dist/uCarDvr-pywin-v0.1.0-win64.zip
rem Usage: build_exe.bat  (run in this folder; requires: pip install pyinstaller)

setlocal
set VERSION=0.1.0
set APPNAME=uCarDvr-pywin
set OUTDIR=dist/uCarDvr-pywin-v%VERSION%-win64
set SL=\

cd /d "%~dp0"

python -m PyInstaller --noconfirm --clean --name %APPNAME% --onedir --uac-admin --distpath %OUTDIR% --workpath build/tmp --specpath build xufs_player.py || goto :fail

rem lift exe and _internal to the top level of the output folder
move "%OUTDIR%\%APPNAME%\%APPNAME%.exe" "%OUTDIR%/" || goto :fail
move "%OUTDIR%\%APPNAME%\_internal" "%OUTDIR%/_internal" || goto :fail
rmdir /s /q "%OUTDIR%\%APPNAME%"

rem include README in the package, then zip it
powershell -NoProfile -Command "Copy-Item 'README.md' '%OUTDIR%/README.md' -Force; Remove-Item '%OUTDIR%.zip' -ErrorAction SilentlyContinue; Compress-Archive -Path '%OUTDIR%/*' -DestinationPath '%OUTDIR%.zip' -Force" || goto :fail

echo.
echo BUILD OK: %OUTDIR%.zip
exit /b 0

:fail
echo.
echo BUILD FAILED
exit /b 1
