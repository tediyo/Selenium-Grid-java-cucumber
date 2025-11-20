# PowerShell script to run tests with Selenium Grid
# Usage: .\run-tests-with-grid.ps1 -GridHubUrl "http://localhost:4444" [-Browser "edge"] [-CucumberTag "@smoke_login"]
# Example: .\run-tests-with-grid.ps1 -GridHubUrl "http://localhost:4444" -Browser "edge" -CucumberTag "@smoke_login"

param(
    [Parameter(Mandatory=$true)]
    [string]$GridHubUrl,
    
    [Parameter(Mandatory=$false)]
    [string]$Browser = "edge",
    
    [Parameter(Mandatory=$false)]
    [string]$CucumberTag = ""
)

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Running Tests with Selenium Grid" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Grid Hub URL: $GridHubUrl" -ForegroundColor Yellow
Write-Host "Browser: $Browser" -ForegroundColor Yellow
if ($CucumberTag) {
    Write-Host "Cucumber Tag: $CucumberTag" -ForegroundColor Yellow
}
Write-Host ""

# Build Maven command
$mavenArgs = @(
    "test",
    "-DgridHubUrl=$GridHubUrl",
    "-Dbrowser=$Browser"
)

# Add Cucumber tag filter if provided
if ($CucumberTag) {
    $mavenArgs += "-Dcucumber.filter.tags=$CucumberTag"
}

# Run Maven tests
& .\mvnw.cmd $mavenArgs

Write-Host ""
Write-Host "Tests completed!" -ForegroundColor Green

