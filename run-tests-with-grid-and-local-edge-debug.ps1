# PowerShell script to run tests with Selenium Grid using local Edge with debugging
# Usage: .\run-tests-with-grid-and-local-edge-debug.ps1 [cucumber-tag] [grid-hub-url]
# Example: .\run-tests-with-grid-and-local-edge-debug.ps1 "@smoke_login" "http://localhost:4444"

param(
    [string]$CucumberTag = "@smoke_login",
    [string]$GridHubUrl = "http://localhost:4444"
)

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Running Tests with Grid + Local Edge Debug" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Grid Hub URL: $GridHubUrl" -ForegroundColor Yellow
Write-Host "Browser: Edge (Local with Remote Debugging)" -ForegroundColor Yellow
Write-Host "Cucumber Tag: $CucumberTag" -ForegroundColor Yellow
Write-Host ""
Write-Host "Make sure:" -ForegroundColor Yellow
Write-Host "1. Grid Hub is running" -ForegroundColor Gray
Write-Host "2. Grid Node is running locally (using local browsers)" -ForegroundColor Gray
Write-Host "3. Edge is started with: --remote-debugging-port=9222" -ForegroundColor Gray
Write-Host ""

# Check if Edge is running
$edgeProcess = Get-Process -Name msedge -ErrorAction SilentlyContinue
if ($edgeProcess) {
    Write-Host "Edge process found. Make sure it was started with --remote-debugging-port=9222" -ForegroundColor Yellow
} else {
    Write-Host "Starting Edge with remote debugging..." -ForegroundColor Green
    Start-Process -FilePath "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" `
        -ArgumentList "--remote-debugging-port=9222", "--user-data-dir=C:/EdgeDebugProfile"
    Write-Host "Waiting 3 seconds for Edge to initialize..." -ForegroundColor Yellow
    Start-Sleep -Seconds 3
}

Write-Host ""
Write-Host "Running tests with Grid and local Edge debugging..." -ForegroundColor Green
Write-Host ""

# Run tests with both Grid and debugging enabled
$mavenArgs = @(
    "test",
    "-DgridHubUrl=$GridHubUrl",
    "-Dbrowser=edge",
    "-DattachDebug=true",
    "-DdebugPort=9222",
    "-Dcucumber.filter.tags=$CucumberTag"
)

& .\mvnw.cmd $mavenArgs

Write-Host ""
Write-Host "Tests completed!" -ForegroundColor Green

