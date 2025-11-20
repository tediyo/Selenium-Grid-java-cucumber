@echo off
REM Script to run tests in parallel across multiple browsers (Edge, Chrome, Firefox)
REM Usage: run-tests-parallel-multi-browser.bat [cucumber-tag] [grid-hub-url]
REM Example: run-tests-parallel-multi-browser.bat @smoke_login http://localhost:4444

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
echo Running Tests in Parallel - Multi-Browser
echo ========================================
echo Grid Hub URL: %GRID_HUB_URL%
echo Cucumber Tag: %CUCUMBER_TAG%
echo.
echo Tests will run across:
echo   - 3 Edge instances (ports 9222-9224)
echo   - 3 Chrome instances (ports 9225-9227)
echo   - 3 Firefox instances (managed by Grid)
echo.

REM Run tests - Grid will distribute across all available browsers
call mvnw.cmd test "-DgridHubUrl=%GRID_HUB_URL%" "-Dcucumber.filter.tags=%CUCUMBER_TAG%"

echo.
echo Tests completed!
pause

