# PowerShell script to start multiple Edge browsers with debugging for parallel execution
# Usage: .\start-multiple-edge-debug.ps1 [number-of-instances]
# Example: .\start-multiple-edge-debug.ps1 3

param(
    [int]$NumInstances = 3
)

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Starting $NumInstances Edge Instances with Debugging" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$basePort = 9222
$edgeInstances = @()

for ($i = 1; $i -le $NumInstances; $i++) {
    $port = $basePort + $i - 1
    $profileDir = "C:/EdgeDebugProfile$i"
    
    Write-Host "Starting Edge instance $i on port $port with profile $profileDir..." -ForegroundColor Yellow
    
    $process = Start-Process -FilePath "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" `
        -ArgumentList "--remote-debugging-port=$port", "--user-data-dir=$profileDir" `
        -PassThru
    
    $edgeInstances += @{
        Instance = $i
        Port = $port
        ProcessId = $process.Id
        Profile = $profileDir
    }
    
    Start-Sleep -Seconds 1
}

Write-Host ""
Write-Host "All Edge instances started!" -ForegroundColor Green
Write-Host ""
Write-Host "Instance Details:" -ForegroundColor Cyan
foreach ($instance in $edgeInstances) {
    Write-Host "  Instance $($instance.Instance): Port $($instance.Port), PID $($instance.ProcessId), Profile $($instance.Profile)" -ForegroundColor Gray
}
Write-Host ""
Write-Host "Ports: $basePort to $($basePort + $NumInstances - 1)" -ForegroundColor Yellow
Write-Host ""
Write-Host "To close all instances, run:" -ForegroundColor Yellow
Write-Host "  Stop-Process -Name msedge -Force" -ForegroundColor Gray
Write-Host ""

