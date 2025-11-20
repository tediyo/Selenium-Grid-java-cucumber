# PowerShell script to start Selenium Grid Node using Standalone JAR
# Usage: .\start-selenium-grid-node-jar.ps1 [hub-url]

param(
    [string]$HubUrl = "http://localhost:4444"
)

$JAR_FILE = "selenium-server-4.38.0.jar"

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
Write-Host "Starting Selenium Grid Node" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "JAR File: $JAR_FILE" -ForegroundColor Yellow
Write-Host "Hub URL: $HubUrl" -ForegroundColor Yellow
Write-Host ""
Write-Host "This node will register with the Hub at: $HubUrl" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop the Node" -ForegroundColor Yellow
Write-Host ""

# Start the Node
java -jar $JAR_FILE node --hub $HubUrl

