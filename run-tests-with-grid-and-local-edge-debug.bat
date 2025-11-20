@echo off
REM Script to run tests with Selenium Grid using local Edge with debugging
REM This combines Grid session management with local Edge debugging

set CUCUMBER_TAG=%1
if "%CUCUMBER_TAG%"=="" (
    set CUCUMBER_TAG=@smoke_login
)

set GRID_HUB_URL=%2
if "%GRID_HUB_URL%"=="" (
    set GRID_HUB_URL=http://localhost:4444
)

echo.
echo ========================================
echo Running Tests with Grid + Local Edge Debug
echo ========================================
echo Grid Hub URL: %GRID_HUB_URL%
echo Browser: Edge (Local with Remote Debugging)
echo Cucumber Tag: %CUCUMBER_TAG%
echo.
echo Make sure:
echo 1. Grid Hub is running
echo 2. Grid Node is running locally (using local browsers)
echo 3. Edge is started with: --remote-debugging-port=9222
echo.

REM Check if Edge is running with debugging
echo Checking if Edge is running with debugging...
tasklist /FI "IMAGENAME eq msedge.exe" 2>NUL | find /I /N "msedge.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo Edge process found. Make sure it was started with --remote-debugging-port=9222
) else (
    echo Starting Edge with remote debugging...
    start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile"
    echo Waiting 3 seconds for Edge to initialize...
    timeout /t 3 /nobreak >nul
)

echo.
echo Running tests with Grid and local Edge debugging...
echo.

REM Run tests with both Grid and debugging enabled
call mvnw.cmd test "-DgridHubUrl=%GRID_HUB_URL%" "-Dbrowser=edge" "-DattachDebug=true" "-DdebugPort=9222" "-Dcucumber.filter.tags=%CUCUMBER_TAG%"

echo.
echo Tests completed!
pause

