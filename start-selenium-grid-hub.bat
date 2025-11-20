@echo off
REM Script to start Selenium Grid Hub
REM Make sure you have selenium-server-standalone.jar or use Docker

echo Starting Selenium Grid Hub...
echo.

REM Option 1: Using standalone JAR (if you have it)
REM java -jar selenium-server-standalone.jar -role hub

REM Option 2: Using Docker (recommended)
echo Using Docker to start Selenium Grid Hub...
echo Make sure Docker is running!
echo.

docker run -d -p 4444:4444 -p 7900:7900 --shm-size="2g" --name selenium-hub selenium/hub:latest

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Selenium Grid Hub started successfully!
    echo Hub URL: http://localhost:4444
    echo Grid Console: http://localhost:4444/grid/console
    echo VNC Viewer: http://localhost:7900 (password: secret)
    echo.
    echo To stop the hub, run: docker stop selenium-hub
    echo To remove the container, run: docker rm selenium-hub
) else (
    echo.
    echo Failed to start Selenium Grid Hub.
    echo Make sure Docker is installed and running.
    echo.
    echo Alternative: Download selenium-server-standalone.jar and run:
    echo java -jar selenium-server-standalone.jar -role hub
)

pause

