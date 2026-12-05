@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0jdk-17.0.20.1+1\bin\javac.exe" (
  set "JAVA_HOME=%~dp0jdk-17.0.20.1+1"
) else if exist "C:\zero-hour-arsenal\jdk-17.0.20.1+1\bin\javac.exe" (
  set "JAVA_HOME=C:\zero-hour-arsenal\jdk-17.0.20.1+1"
)
if defined JAVA_HOME set "PATH=%JAVA_HOME%\bin;%PATH%"
java -version
call gradlew.bat clean build -x test
if errorlevel 1 (
  echo BUILD FAILED. Send console output for debugging.
  pause
  exit /b 1
)
if not exist dist mkdir dist
copy /Y "build\libs\zerohourarsenal-0.1.6.3.jar" "dist\zerohourarsenal-0.1.6.3.jar"
if errorlevel 1 (
  echo Built JAR was not found under build\libs.
  pause
  exit /b 1
)
echo Ready: dist\zerohourarsenal-0.1.6.3.jar
pause
