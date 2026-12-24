@echo off
setlocal

set "MVNW_DIR=%~dp0"
set "MVN_CACHE=%MVNW_DIR%.mvn\apache-maven"
set "MVN_ZIP=%TEMP%\apache-maven-3.10.2-bin.zip"
set "MVN_HOME=%MVN_CACHE%\apache-maven-3.10.2"

if not exist "%MVN_HOME%\bin\mvn.cmd" (
    echo Downloading Maven 3.10.2...
    C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.10.2/apache-maven-3.10.2-bin.zip' -OutFile '%MVN_ZIP%'; if (-not (Test-Path '%MVN_CACHE%')) { New-Item -ItemType Directory -Path '%MVN_CACHE%' | Out-Null }; Expand-Archive -LiteralPath '%MVN_ZIP%' -DestinationPath '%MVN_CACHE%' -Force"
    if errorlevel 1 exit /b 1
)

"%MVN_HOME%\bin\mvn.cmd" %*
