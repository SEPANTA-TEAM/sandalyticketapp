@echo off
REM Gradle Wrapper script for Windows

setlocal enabledelayedexpansion

set SCRIPT_DIR=%~dp0
set GRADLE_VERSION=8.1
set GRADLE_SHA=62e345cd5d3cc3e34e2eaa0d184b5c0a26263c20a0e5e28f2288655eb119ab6d

set GRADLE_HOME=%SCRIPT_DIR%.gradle
set GRADLE_ZIP=%GRADLE_HOME%\gradle-%GRADLE_VERSION%-bin.zip
set GRADLE_DIR=%GRADLE_HOME%\gradle-%GRADLE_VERSION%

REM بررسی وجود Gradle
if not exist "%GRADLE_DIR%" (
    echo دانلود Gradle %GRADLE_VERSION%...
    if not exist "%GRADLE_HOME%" mkdir "%GRADLE_HOME%"
    
    REM دانلود با curl یا powershell
    where curl >nul 2>&1
    if !errorlevel! equ 0 (
        curl -L "https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip" -o "%GRADLE_ZIP%"
    ) else (
        powershell -Command "Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile '%GRADLE_ZIP%'"
    )
    
    REM استخراج
    powershell -Command "Expand-Archive -Path '%GRADLE_ZIP%' -DestinationPath '%GRADLE_HOME%'"
    del "%GRADLE_ZIP%"
)

REM اجرای Gradle
"%GRADLE_DIR%\bin\gradle.bat" %*
