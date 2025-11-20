@echo off
REM Simple script to run smoke_login tests with Edge debugging
REM This matches the exact command format you specified

echo Starting Edge with remote debugging on port 9222...
start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile"

echo Waiting 3 seconds for Edge to initialize...
timeout /t 3 /nobreak >nul

echo.
echo Running smoke_login tests...
echo.

REM Run the exact command format you specified
call mvnw.cmd test "-Dcucumber.filter.tags=@smoke_login" "-DattachDebug=true" "-DdebugPort=9222" "-Dbrowser=edge"

echo.
echo Tests completed. Press any key to close Edge...
pause >nul

taskkill /F /IM msedge.exe /FI "WINDOWTITLE eq *" >nul 2>&1
echo Done!

