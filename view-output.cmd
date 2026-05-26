@echo off
setlocal

cd /d "%~dp0"

if not exist output\part-r-00000 (
    echo Output file not found. Run run-wordcount.cmd first.
    exit /b 1
)

type output\part-r-00000
