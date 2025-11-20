@echo off
setlocal enabledelayedexpansion
REM Script to start multiple browsers (Edge, Chrome, Firefox) with debugging
REM Usage: start-multiple-browsers-debug.bat [edge-count] [chrome-count] [firefox-count]
REM Example: start-multiple-browsers-debug.bat 3 3 3

set EDGE_COUNT=%1
set CHROME_COUNT=%2
set FIREFOX_COUNT=%3

if "%EDGE_COUNT%"=="" set EDGE_COUNT=3
if "%CHROME_COUNT%"=="" set CHROME_COUNT=3
if "%FIREFOX_COUNT%"=="" set FIREFOX_COUNT=3

echo.
echo ========================================
echo Starting Multiple Browser Instances
echo ========================================
echo Edge: %EDGE_COUNT% instances
echo Chrome: %CHROME_COUNT% instances
echo Firefox: %FIREFOX_COUNT% instances
echo.

set BASE_PORT=9222
set CURRENT_PORT=%BASE_PORT%

REM Start Edge instances
echo Starting Edge instances...
for /L %%i in (1,1,%EDGE_COUNT%) do (
    set PROFILE_DIR=C:/EdgeDebugProfile%%i
    echo   Starting Edge instance %%i on port !CURRENT_PORT!...
    start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=!CURRENT_PORT! --user-data-dir="!PROFILE_DIR!"
    set /a CURRENT_PORT+=1
    timeout /t 1 /nobreak >nul
)

REM Start Chrome instances
echo.
echo Starting Chrome instances...
for /L %%i in (1,1,%CHROME_COUNT%) do (
    set PROFILE_DIR=C:/ChromeDebugProfile%%i
    echo   Starting Chrome instance %%i on port !CURRENT_PORT!...
    start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=!CURRENT_PORT! --user-data-dir="!PROFILE_DIR!"
    set /a CURRENT_PORT+=1
    timeout /t 1 /nobreak >nul
)

echo.
echo All browser instances started!
echo.
echo Ports used:
echo   Edge: %BASE_PORT% to %BASE_PORT%+%EDGE_COUNT%-1
echo   Chrome: %BASE_PORT%+%EDGE_COUNT% to %BASE_PORT%+%EDGE_COUNT%+%CHROME_COUNT%-1
echo.
echo Press any key to close all browser instances...
pause >nul

REM Close all browser instances
taskkill /F /IM msedge.exe >nul 2>&1
taskkill /F /IM chrome.exe >nul 2>&1
taskkill /F /IM firefox.exe >nul 2>&1
echo All browser instances closed.

