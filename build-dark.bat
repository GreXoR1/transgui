@echo off
setlocal
cd /d "%~dp0"

set "LAZ=%~1"
if not defined LAZ set "LAZ=C:\lazarus"
if not exist "%LAZ%\lazbuild.exe" goto nolaz

set "PCP=%TEMP%\transgui-lazarus-pcp"
if not exist "%PCP%" mkdir "%PCP%"

"%LAZ%\lazbuild.exe" -B trcomp.lpk "--lazarusdir=%LAZ%" "--pcp=%PCP%"
if errorlevel 1 goto err
"%LAZ%\lazbuild.exe" -B transgui.lpi "--lazarusdir=%LAZ%" "--pcp=%PCP%"
if errorlevel 1 goto err
if not exist transgui.exe goto err

set "OUT=Release\transgui-dark"
if not exist "%OUT%\lang" mkdir "%OUT%\lang"
copy /y transgui.exe "%OUT%\" >nul
if errorlevel 1 goto err
copy /y LICENSE "%OUT%\" >nul
copy /y lang\transgui.* "%OUT%\lang\" >nul
if exist "%LAZ%\fpc\3.2.2\bin\x86_64-win64" goto dll64
copy /y setup\win\openssl\*.dll "%OUT%\" >nul
goto done
:dll64
copy /y setup\win_amd64\openssl\*.dll "%OUT%\" >nul

:done
echo.
echo OK: %CD%\%OUT%\transgui.exe
pause
exit /b 0

:nolaz
echo Lazarus was not found in "%LAZ%".
echo Install Lazarus 2.2.6, or run: build-dark.bat "D:\path\to\lazarus"
pause
exit /b 1

:err
echo.
echo BUILD FAILED. Copy the messages above.
pause
exit /b 1
