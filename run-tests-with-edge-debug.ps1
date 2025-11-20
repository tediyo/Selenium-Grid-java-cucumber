# PowerShell script to start Edge with remote debugging and run tests
# Usage: .\run-tests-with-edge-debug.ps1 [cucumber-tag]
# Example: .\run-tests-with-edge-debug.ps1 "@smoke_login"

param(
    [string]$CucumberTag = ""
)

Write-Host "Starting Edge with remote debugging on port 9222..." -ForegroundColor Green

# Start Edge with remote debugging in the background
$edgeProcess = Start-Process -FilePath "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" `
    -ArgumentList "--remote-debugging-port=9222", "--user-data-dir=C:/EdgeDebugProfile" `
    -PassThru

Write-Host "Edge started with PID: $($edgeProcess.Id)" -ForegroundColor Green
Write-Host "Waiting 3 seconds for Edge to initialize..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

Write-Host "`nRunning tests with Edge debugging attachment..." -ForegroundColor Green
Write-Host "Browser: edge, AttachDebug: true, DebugPort: 9222" -ForegroundColor Cyan
if ($CucumberTag) {
    Write-Host "Cucumber Tag: $CucumberTag" -ForegroundColor Cyan
}
Write-Host ""

# Build Maven command with required properties
$mavenArgs = @(
    "test",
    "-Dbrowser=edge",
    "-DattachDebug=true",
    "-DdebugPort=9222"
)

# Add Cucumber tag filter if provided
if ($CucumberTag) {
    $mavenArgs += "-Dcucumber.filter.tags=$CucumberTag"
}

# Run Maven tests with system properties to attach to Edge debugging
& .\mvnw.cmd $mavenArgs

Write-Host "`nTests completed. Press any key to close Edge..." -ForegroundColor Yellow
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

# Close Edge process
Write-Host "Closing Edge..." -ForegroundColor Green
Stop-Process -Id $edgeProcess.Id -Force -ErrorAction SilentlyContinue

Write-Host "Done!" -ForegroundColor Green

