@echo off
REM Batch script to run tests with Selenium Grid
REM Usage: run-tests-with-grid.bat [grid-hub-url] [browser] [cucumber-tag]
REM Example: run-tests-with-grid.bat http://localhost:4444 edge @smoke_login

set GRID_HUB_URL=%1
set BROWSER=%2
set CUCUMBER_TAG=%3

if "%GRID_HUB_URL%"=="" (
    echo Error: Grid Hub URL is required
    echo Usage: run-tests-with-grid.bat [grid-hub-url] [browser] [cucumber-tag]
    echo Example: run-tests-with-grid.bat http://localhost:4444 edge @smoke_login
    exit /b 1
)

if "%BROWSER%"=="" (
    set BROWSER=edge
)

echo.
echo ========================================
echo Running Tests with Selenium Grid
echo ========================================
echo Grid Hub URL: %GRID_HUB_URL%
echo Browser: %BROWSER%
if not "%CUCUMBER_TAG%"=="" (
    echo Cucumber Tag: %CUCUMBER_TAG%
)
echo.

REM Build Maven command
set MAVEN_ARGS=test "-DgridHubUrl=%GRID_HUB_URL%" "-Dbrowser=%BROWSER%"

REM Add Cucumber tag filter if provided
if not "%CUCUMBER_TAG%"=="" (
    set MAVEN_ARGS=%MAVEN_ARGS% "-Dcucumber.filter.tags=%CUCUMBER_TAG%"
)

REM Run Maven tests
call mvnw.cmd %MAVEN_ARGS%

echo.
echo Tests completed!
pause

