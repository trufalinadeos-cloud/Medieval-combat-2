@echo off
setlocal
set GRADLE_VERSION=8.1.1
set GRADLE_USER_HOME=%USERPROFILE%\.gradle
set GRADLE_HOME=%GRADLE_USER_HOME%\manual-dists\gradle-%GRADLE_VERSION%
set GRADLE_EXE=%GRADLE_HOME%\bin\gradle.bat
if not exist "%GRADLE_EXE%" (
    if not exist "%GRADLE_USER_HOME%\manual-dists" mkdir "%GRADLE_USER_HOME%\manual-dists"
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; $zip=Join-Path $env:TEMP 'gradle-%GRADLE_VERSION%-bin.zip'; Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip' -OutFile $zip; Expand-Archive -Path $zip -DestinationPath '%GRADLE_USER_HOME%\manual-dists' -Force; Remove-Item $zip"
    if errorlevel 1 exit /b %ERRORLEVEL%
)
call "%GRADLE_EXE%" %*
exit /b %ERRORLEVEL%
