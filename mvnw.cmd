@echo off
setlocal

set "PROJECT_DIR=%~dp0"
set "MAVEN_VERSION=3.9.9"
set "MAVEN_DIR=%PROJECT_DIR%.mvn\apache-maven-%MAVEN_VERSION%"
set "MAVEN_ZIP=%PROJECT_DIR%.mvn\apache-maven-%MAVEN_VERSION%-bin.zip"
set "MAVEN_CMD=%MAVEN_DIR%\bin\mvn.cmd"
set "MAVEN_URL=https://archive.apache.org/dist/maven/maven-3/%MAVEN_VERSION%/binaries/apache-maven-%MAVEN_VERSION%-bin.zip"
set "HADOOP_HELPER_DIR=%PROJECT_DIR%.mvn\hadoop"
set "HADOOP_BIN_DIR=%HADOOP_HELPER_DIR%\bin"
set "WINUTILS_URL=https://github.com/cdarlint/winutils/raw/master/hadoop-3.3.6/bin/winutils.exe"
set "HADOOP_DLL_URL=https://github.com/cdarlint/winutils/raw/master/hadoop-3.3.6/bin/hadoop.dll"

if not exist "%MAVEN_CMD%" (
    echo Downloading Apache Maven %MAVEN_VERSION%...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; New-Item -ItemType Directory -Force -Path '%PROJECT_DIR%.mvn' | Out-Null; Invoke-WebRequest -Uri '%MAVEN_URL%' -OutFile '%MAVEN_ZIP%'; Expand-Archive -Force -Path '%MAVEN_ZIP%' -DestinationPath '%PROJECT_DIR%.mvn'"
    if errorlevel 1 exit /b 1
)

if not exist "%HADOOP_BIN_DIR%\winutils.exe" (
    echo Downloading Windows Hadoop helper winutils.exe...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; New-Item -ItemType Directory -Force -Path '%HADOOP_BIN_DIR%' | Out-Null; Invoke-WebRequest -Uri '%WINUTILS_URL%' -OutFile '%HADOOP_BIN_DIR%\winutils.exe'"
    if errorlevel 1 exit /b 1
)

if not exist "%HADOOP_BIN_DIR%\hadoop.dll" (
    echo Downloading Windows Hadoop helper hadoop.dll...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; New-Item -ItemType Directory -Force -Path '%HADOOP_BIN_DIR%' | Out-Null; Invoke-WebRequest -Uri '%HADOOP_DLL_URL%' -OutFile '%HADOOP_BIN_DIR%\hadoop.dll'"
    if errorlevel 1 exit /b 1
)

set "HADOOP_HOME=%HADOOP_HELPER_DIR%"
set "PATH=%HADOOP_BIN_DIR%;%PATH%"
set "MAVEN_OPTS=-Djava.security.manager=allow %MAVEN_OPTS%"

"%MAVEN_CMD%" %*
exit /b %errorlevel%
