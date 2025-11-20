@echo off
REM Batch script to start Edge with remote debugging and run tests
REM Usage: run-tests-with-edge-debug.bat [cucumber-tag]
REM Example: run-tests-with-edge-debug.bat @smoke_login

set CUCUMBER_TAG=%1

echo Starting Edge with remote debugging on port 9222...

REM Start Edge with remote debugging
start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile"

echo Waiting 3 seconds for Edge to initialize...
timeout /t 3 /nobreak >nul

echo.
echo Running tests with Edge debugging attachment...
echo Browser: edge, AttachDebug: true, DebugPort: 9222
if not "%CUCUMBER_TAG%"=="" (
    echo Cucumber Tag: %CUCUMBER_TAG%
)
echo.

REM Build Maven command
set MAVEN_ARGS=test -Dbrowser=edge -DattachDebug=true -DdebugPort=9222

REM Add Cucumber tag filter if provided
if not "%CUCUMBER_TAG%"=="" (
    set MAVEN_ARGS=%MAVEN_ARGS% "-Dcucumber.filter.tags=%CUCUMBER_TAG%"
)

REM Run Maven tests with system properties to attach to Edge debugging
call mvnw.cmd %MAVEN_ARGS%

echo.
echo Tests completed. Press any key to close Edge...
pause >nul

REM Close Edge (find and kill the process)
taskkill /F /IM msedge.exe /FI "WINDOWTITLE eq *" >nul 2>&1

echo Done!

