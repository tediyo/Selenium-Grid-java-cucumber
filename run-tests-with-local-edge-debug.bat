@echo off
REM Script to run tests with local Edge browser using remote debugging
REM This does NOT use Selenium Grid - it connects directly to your local Edge

set CUCUMBER_TAG=%1
if "%CUCUMBER_TAG%"=="" (
    set CUCUMBER_TAG=@smoke_login
)

echo.
echo ========================================
echo Running Tests with Local Edge Debugging
echo ========================================
echo Browser: Edge (Local with Remote Debugging)
echo Cucumber Tag: %CUCUMBER_TAG%
echo.
echo Make sure Edge is already running with:
echo   "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile"
echo.

REM Start Edge with remote debugging if not already running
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
echo Running tests...
echo.

REM Run tests with Edge debugging (NOT Grid)
call mvnw.cmd test "-Dcucumber.filter.tags=%CUCUMBER_TAG%" "-DattachDebug=true" "-DdebugPort=9222" "-Dbrowser=edge"

echo.
echo Tests completed!
pause

