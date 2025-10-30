@echo off
echo Building and running Hoen Scanner...
mvn clean package -DskipTests
if %ERRORLEVEL% EQU 0 (
    echo Build successful! Starting application...
    java -jar target\hoen-scanner-1.0-SNAPSHOT.jar server config.yml
) else (
    echo Build failed!
    pause
)
