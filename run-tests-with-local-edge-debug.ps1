# PowerShell script to run tests with local Edge browser using remote debugging
# Usage: .\run-tests-with-local-edge-debug.ps1 [cucumber-tag]
# Example: .\run-tests-with-local-edge-debug.ps1 "@smoke_login"

param(
    [string]$CucumberTag = "@smoke_login"
)

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Running Tests with Local Edge Debugging" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Browser: Edge (Local with Remote Debugging)" -ForegroundColor Yellow
Write-Host "Cucumber Tag: $CucumberTag" -ForegroundColor Yellow
Write-Host ""
Write-Host "Make sure Edge is already running with:" -ForegroundColor Yellow
Write-Host '  "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile"' -ForegroundColor Gray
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
Write-Host "Running tests..." -ForegroundColor Green
Write-Host ""

# Run tests with Edge debugging (NOT Grid)
$mavenArgs = @(
    "test",
    "-Dcucumber.filter.tags=$CucumberTag",
    "-DattachDebug=true",
    "-DdebugPort=9222",
    "-Dbrowser=edge"
)

& .\mvnw.cmd $mavenArgs

Write-Host ""
Write-Host "Tests completed!" -ForegroundColor Green

