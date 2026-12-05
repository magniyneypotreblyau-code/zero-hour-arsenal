@echo off
setlocal
cd /d "%~dp0"
if exist "C:\zero-hour-arsenal\jdk-17.0.20.1+1\bin\javac.exe" set "JAVA_HOME=C:\zero-hour-arsenal\jdk-17.0.20.1+1"
if exist "%~dp0jdk-17.0.20.1+1\bin\javac.exe" set "JAVA_HOME=%~dp0jdk-17.0.20.1+1"
if defined JAVA_HOME set "PATH=%JAVA_HOME%\bin;%PATH%"
echo Java 17 JDK is required:
java -version
javac -version
if errorlevel 1 (
  echo JDK compiler was not found. Set JAVA_HOME to an installed JDK 17.
  pause
  exit /b 1
)
call gradlew.bat clean build
if errorlevel 1 (
  echo BUILD FAILED - see the error above.
  pause
  exit /b 1
)
if not exist dist mkdir dist
copy /Y "build\libs\zerohourarsenal-0.1.7.4.jar" "dist\zerohourarsenal-0.1.7.4.jar"
if errorlevel 1 (
  echo Built JAR was not found under build\libs.
  pause
  exit /b 1
)
echo Ready: dist\zerohourarsenal-0.1.7.4.jar
explorer dist
pause
