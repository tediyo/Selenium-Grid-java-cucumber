@echo off
setlocal enabledelayedexpansion
REM Script to start multiple Edge browsers with debugging for parallel execution
REM Usage: start-multiple-edge-debug.bat [number-of-instances]
REM Example: start-multiple-edge-debug.bat 3

set NUM_INSTANCES=%1
if "%NUM_INSTANCES%"=="" (
    set NUM_INSTANCES=3
)

echo.
echo ========================================
echo Starting %NUM_INSTANCES% Edge Instances with Debugging
echo ========================================
echo.

for /L %%i in (1,1,%NUM_INSTANCES%) do (
    set /a PORT=9222 + %%i - 1
    set PROFILE_DIR=C:/EdgeDebugProfile%%i
    
    echo Starting Edge instance %%i on port !PORT! with profile !PROFILE_DIR!...
    start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=!PORT! --user-data-dir="!PROFILE_DIR!"
    
    timeout /t 1 /nobreak >nul
)

echo.
echo All Edge instances started!
echo Ports: 9222 to %NUM_INSTANCES% (9222, 9223, 9224, etc.)
echo.
echo Press any key to close all Edge instances...
pause >nul

REM Close all Edge instances
taskkill /F /IM msedge.exe >nul 2>&1
echo All Edge instances closed.

