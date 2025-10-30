@echo off
echo Compiling and running Simple Hoen Scanner...
echo.

REM Create build directory
if not exist "build" mkdir build

REM Compile all Java files
echo Compiling Java files...
javac -d build src\main\java\com\skyscanner\*.java

if %ERRORLEVEL% NEQ 0 (
    echo Compilation failed!
    pause
    exit /b 1
)

echo Compilation successful!
echo Starting Simple Hoen Scanner on port 8080...
echo.

REM Run the simple version
java -cp build com.skyscanner.SimpleHoenScanner

pause
