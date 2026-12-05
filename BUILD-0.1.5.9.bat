@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0jdk-17.0.20.1+1\bin\java.exe" (
  set "JAVA_HOME=%~dp0jdk-17.0.20.1+1"
  set "PATH=%~dp0jdk-17.0.20.1+1\bin;%PATH%"
)
call gradlew.bat clean build -x test
if errorlevel 1 (
  echo Build failed. See the error above.
  pause
  exit /b 1
)
if not exist dist mkdir dist
copy /Y "build\libs\zerohourarsenal-0.1.5.9.jar" "dist\zerohourarsenal-0.1.5.9.jar"
echo Ready: dist\zerohourarsenal-0.1.5.9.jar
pause
