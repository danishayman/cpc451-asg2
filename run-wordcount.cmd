@echo off
setlocal

cd /d "%~dp0"

if exist output (
    rmdir /s /q output
)

call mvnw.cmd compile exec:java "-Dexec.args=input/sample.txt output"
if errorlevel 1 exit /b %errorlevel%

echo.
echo Word count result:
type output\part-r-00000
