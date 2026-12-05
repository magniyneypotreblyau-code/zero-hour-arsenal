@echo off
setlocal
cd /d "%~dp0"
if exist "C:\zero-hour-arsenal\jdk-17.0.20.1+1\bin\java.exe" set "JAVA_HOME=C:\zero-hour-arsenal\jdk-17.0.20.1+1"
if exist "%~dp0jdk-17.0.20.1+1\bin\java.exe" set "JAVA_HOME=%~dp0jdk-17.0.20.1+1"
if defined JAVA_HOME set "PATH=%JAVA_HOME%\bin;%PATH%"
echo Using Java:
java -version
call gradlew.bat build -x test
if errorlevel 1 (
  echo BUILD FAILED - see the error above.
  pause
  exit /b 1
)
echo BUILD SUCCESSFUL - JAR files are in build\libs
explorer build\libs
pause
