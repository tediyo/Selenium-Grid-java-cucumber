@echo off
REM Script to start Selenium Grid Node
REM Make sure you have selenium-server-standalone.jar or use Docker

set HUB_URL=%1
if "%HUB_URL%"=="" (
    set HUB_URL=http://localhost:4444
)

echo Starting Selenium Grid Node...
echo Connecting to Hub: %HUB_URL%
echo.

REM Option 1: Using standalone JAR (if you have it)
REM java -jar selenium-server-standalone.jar -role node -hub %HUB_URL%

REM Option 2: Using Docker (recommended)
echo Using Docker to start Selenium Grid Node (Chrome, Edge, Firefox)...
echo Make sure Docker is running!
echo.

docker run -d -p 5555:5555 --shm-size="2g" --name selenium-node-chrome -e HUB_HOST=host.docker.internal -e HUB_PORT=4444 selenium/node-chrome:latest

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Selenium Grid Node started successfully!
    echo Node is connected to Hub at: %HUB_URL%
    echo.
    echo To stop the node, run: docker stop selenium-node-chrome
    echo To remove the container, run: docker rm selenium-node-chrome
) else (
    echo.
    echo Failed to start Selenium Grid Node.
    echo Make sure Docker is installed and running.
    echo.
    echo Alternative: Download selenium-server-standalone.jar and run:
    echo java -jar selenium-server-standalone.jar -role node -hub %HUB_URL%
)

pause

