@echo off
setlocal
cd /d "%~dp0"
set "JAVAC=javac"
set "JAVA=java"
if exist "%JAVA_HOME%\bin\javac.exe" (
 set "JAVAC=%JAVA_HOME%\bin\javac.exe"
 set "JAVA=%JAVA_HOME%\bin\java.exe"
) else if exist "C:\Program Files\Java\jdk1.8.0_111\bin\javac.exe" (
 set "JAVAC=C:\Program Files\Java\jdk1.8.0_111\bin\javac.exe"
 set "JAVA=C:\Program Files\Java\jdk1.8.0_111\bin\java.exe"
)
if not exist build\classes mkdir build\classes
"%JAVAC%" -encoding UTF-8 -source 8 -target 8 -cp "lib/*" -d build\classes src\erixon\*.java
if errorlevel 1 (pause & exit /b 1)
xcopy /E /I /Y src\erixon\images build\classes\erixon\images >nul
if errorlevel 1 (pause & exit /b 1)
"%JAVA%" -cp "build\classes;lib/*" erixon.Main
if errorlevel 1 pause
