@echo off
REM Script to start Selenium Grid Node using Standalone JAR
REM Make sure selenium-server-*.jar is in the same directory or specify the path

set JAR_FILE=selenium-server-4.38.0.jar
set HUB_URL=%1

if "%HUB_URL%"=="" (
    set HUB_URL=http://localhost:4444
)

REM Check if JAR file exists in current directory
if not exist "%JAR_FILE%" (
    echo.
    echo ERROR: %JAR_FILE% not found in current directory!
    echo.
    echo Please download Selenium Server Standalone JAR from:
    echo https://www.selenium.dev/downloads/
    echo.
    echo Then either:
    echo 1. Place the JAR file in this directory and rename it to %JAR_FILE%
    echo 2. Or edit this script and set JAR_FILE to your JAR file path
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Starting Selenium Grid Node
echo ========================================
echo JAR File: %JAR_FILE%
echo Hub URL: %HUB_URL%
echo.
echo This node will register with the Hub at: %HUB_URL%
echo.
echo Press Ctrl+C to stop the Node
echo.

REM Start the Node
java -jar %JAR_FILE% node --hub %HUB_URL%

pause

