# PowerShell script to start multiple browsers (Edge, Chrome, Firefox) with debugging for parallel execution
# Usage: .\start-multiple-browsers-debug.ps1 [edge-count] [chrome-count] [firefox-count]
# Example: .\start-multiple-browsers-debug.ps1 3 3 3

param(
    [int]$EdgeCount = 3,
    [int]$ChromeCount = 3,
    [int]$FirefoxCount = 3
)

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting Multiple Browser Instances" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Edge: $EdgeCount instances" -ForegroundColor Yellow
Write-Host "Chrome: $ChromeCount instances" -ForegroundColor Yellow
Write-Host "Firefox: $FirefoxCount instances" -ForegroundColor Yellow
Write-Host ""

$basePort = 9222
$instances = @()

# Start Edge instances
for ($i = 1; $i -le $EdgeCount; $i++) {
    $port = $basePort + $i - 1
    $profileDir = "C:/EdgeDebugProfile$i"
    
    Write-Host "Starting Edge instance $i on port $port..." -ForegroundColor Green
    
    $process = Start-Process -FilePath "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" `
        -ArgumentList "--remote-debugging-port=$port", "--user-data-dir=$profileDir" `
        -PassThru
    
    $instances += @{
        Browser = "Edge"
        Instance = $i
        Port = $port
        ProcessId = $process.Id
        Profile = $profileDir
    }
    
    Start-Sleep -Seconds 1
}

# Start Chrome instances
$chromeBasePort = $basePort + $EdgeCount
for ($i = 1; $i -le $ChromeCount; $i++) {
    $port = $chromeBasePort + $i - 1
    $profileDir = "C:/ChromeDebugProfile$i"
    
    Write-Host "Starting Chrome instance $i on port $port..." -ForegroundColor Green
    
    $process = Start-Process -FilePath "C:\Program Files\Google\Chrome\Application\chrome.exe" `
        -ArgumentList "--remote-debugging-port=$port", "--user-data-dir=$profileDir" `
        -PassThru -ErrorAction SilentlyContinue
    
    if ($process) {
        $instances += @{
            Browser = "Chrome"
            Instance = $i
            Port = $port
            ProcessId = $process.Id
            Profile = $profileDir
        }
    } else {
        Write-Host "  Warning: Chrome not found at default location. Please start manually." -ForegroundColor Yellow
    }
    
    Start-Sleep -Seconds 1
}

# Firefox doesn't use remote debugging port the same way, but we'll note it
if ($FirefoxCount -gt 0) {
    Write-Host ""
    Write-Host "Note: Firefox uses different debugging setup." -ForegroundColor Yellow
    Write-Host "Firefox instances will be managed by Grid Node." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Browser Instances Started" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Instance Details:" -ForegroundColor Cyan
foreach ($instance in $instances) {
    Write-Host "  $($instance.Browser) Instance $($instance.Instance): Port $($instance.Port), PID $($instance.ProcessId)" -ForegroundColor Gray
}
Write-Host ""
Write-Host "Total Instances: $($instances.Count)" -ForegroundColor Green
Write-Host ""
Write-Host "To close all instances, run:" -ForegroundColor Yellow
Write-Host "  Stop-Process -Name msedge,chrome,firefox -Force -ErrorAction SilentlyContinue" -ForegroundColor Gray
Write-Host ""

