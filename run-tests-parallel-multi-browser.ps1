# PowerShell script to run tests in parallel across multiple browsers
# Usage: .\run-tests-parallel-multi-browser.ps1 [cucumber-tag] [grid-hub-url]
# Example: .\run-tests-parallel-multi-browser.ps1 "@smoke_login" "http://localhost:4444"

param(
    [string]$CucumberTag = "@smoke_login",
    [string]$GridHubUrl = "http://localhost:4444"
)

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Running Tests in Parallel - Multi-Browser" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Grid Hub URL: $GridHubUrl" -ForegroundColor Yellow
Write-Host "Cucumber Tag: $CucumberTag" -ForegroundColor Yellow
Write-Host ""
Write-Host "Tests will run across:" -ForegroundColor Cyan
Write-Host "  - 3 Edge instances (ports 9222-9224)" -ForegroundColor Gray
Write-Host "  - 3 Chrome instances (ports 9225-9227)" -ForegroundColor Gray
Write-Host "  - 3 Firefox instances (managed by Grid)" -ForegroundColor Gray
Write-Host ""

# Run tests - Grid will distribute across all available browsers
$mavenArgs = @(
    "test",
    "-DgridHubUrl=$GridHubUrl",
    "-Dcucumber.filter.tags=$CucumberTag"
)

& .\mvnw.cmd $mavenArgs

Write-Host ""
Write-Host "Tests completed!" -ForegroundColor Green

