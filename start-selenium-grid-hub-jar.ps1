# PowerShell script to start Selenium Grid Hub using Standalone JAR
# Usage: .\start-selenium-grid-hub-jar.ps1

$JAR_FILE = "selenium-server-4.38.0.jar"
$HUB_PORT = 4444

# Check if JAR file exists in current directory
if (-not (Test-Path $JAR_FILE)) {
    Write-Host ""
    Write-Host "ERROR: $JAR_FILE not found in current directory!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please download Selenium Server Standalone JAR from:" -ForegroundColor Yellow
    Write-Host "https://www.selenium.dev/downloads/" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Then either:" -ForegroundColor Yellow
    Write-Host "1. Place the JAR file in this directory and rename it to $JAR_FILE"
    Write-Host "2. Or edit this script and set `$JAR_FILE to your JAR file path"
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting Selenium Grid Hub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "JAR File: $JAR_FILE" -ForegroundColor Yellow
Write-Host "Port: $HUB_PORT" -ForegroundColor Yellow
Write-Host ""
Write-Host "Hub URL will be: http://localhost:$HUB_PORT" -ForegroundColor Green
Write-Host "Grid Console: http://localhost:$HUB_PORT/grid/console" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the Hub" -ForegroundColor Yellow
Write-Host ""

# Start the Hub
java -jar $JAR_FILE standalone --port $HUB_PORT

