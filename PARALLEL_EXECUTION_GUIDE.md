# Running Tests in Parallel with Multiple Edge Instances

This guide explains how to run tests in parallel using 3 Edge browser instances.

## Overview

You can run tests in parallel by:
1. Starting 3 Edge instances with different debugging ports
2. Using Selenium Grid to distribute tests across instances
3. Configuring Maven for parallel execution

## Quick Start

### Step 1: Start Grid Hub
```powershell
.\start-selenium-grid-hub-jar.ps1
```

### Step 2: Start 3 Edge Instances with Debugging
```powershell
.\start-multiple-edge-debug.ps1 3
```

This will start:
- Edge Instance 1: Port 9222, Profile `C:/EdgeDebugProfile1`
- Edge Instance 2: Port 9223, Profile `C:/EdgeDebugProfile2`
- Edge Instance 3: Port 9224, Profile `C:/EdgeDebugProfile3`

### Step 3: Start Grid Node (Local)
```powershell
.\start-selenium-grid-node-jar.ps1
```

### Step 4: Run Tests in Parallel
```powershell
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=edge" "-Dcucumber.filter.tags=@smoke_login"
```

## How It Works

### With Selenium Grid (Recommended)

Grid automatically distributes tests across available browser instances:

```
Test 1 → Grid Hub → Edge Instance 1 (Port 9222)
Test 2 → Grid Hub → Edge Instance 2 (Port 9223)
Test 3 → Grid Hub → Edge Instance 3 (Port 9224)
```

**Advantages:**
- Automatic load balancing
- Better resource management
- Easy to scale

### With Maven Parallel Execution

Maven Surefire can run tests in parallel:

```xml
<forkCount>3</forkCount>
<parallel>methods</parallel>
<threadCount>3</threadCount>
```

**Note:** Each fork will need its own Edge instance with a different port.

## Manual Setup

### Start 3 Edge Instances Manually

**Terminal 1:**
```powershell
& "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile1"
```

**Terminal 2:**
```powershell
& "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9223 --user-data-dir="C:/EdgeDebugProfile2"
```

**Terminal 3:**
```powershell
& "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9224 --user-data-dir="C:/EdgeDebugProfile3"
```

## Port Configuration

| Instance | Debug Port | Profile Directory |
|----------|------------|-------------------|
| Edge 1   | 9222       | C:/EdgeDebugProfile1 |
| Edge 2   | 9223       | C:/EdgeDebugProfile2 |
| Edge 3   | 9224       | C:/EdgeDebugProfile3 |

## Complete Workflow

```powershell
# Terminal 1: Start Grid Hub
.\start-selenium-grid-hub-jar.ps1

# Terminal 2: Start 3 Edge Instances
.\start-multiple-edge-debug.ps1 3

# Terminal 3: Start Grid Node
.\start-selenium-grid-node-jar.ps1

# Terminal 4: Run Tests
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=edge" "-Dcucumber.filter.tags=@smoke_login"
```

## Verifying Parallel Execution

1. **Check Grid Console:** http://localhost:4444/grid/console
   - You should see multiple browser sessions active

2. **Check Task Manager:**
   - You should see 3 Edge processes running

3. **Test Execution:**
   - Tests should run faster than sequential execution
   - Multiple browser windows should open simultaneously

## Stopping All Instances

```powershell
# Stop all Edge instances
Stop-Process -Name msedge -Force

# Stop Grid Hub and Node
# Press Ctrl+C in their respective terminals
```

## Troubleshooting

### Issue: Port already in use
- **Solution:** Make sure previous Edge instances are closed
- **Solution:** Use different ports if needed

### Issue: Tests not running in parallel
- **Solution:** Verify Grid has multiple browser instances available
- **Solution:** Check Maven forkCount configuration

### Issue: Browser conflicts
- **Solution:** Each instance must use a different profile directory
- **Solution:** Each instance must use a different debugging port

## Performance Tips

1. **Use Grid** for better load balancing
2. **Match forkCount** to number of Edge instances
3. **Monitor resources** - 3 browsers can be resource-intensive
4. **Use appropriate tags** to filter tests for parallel execution

## Example: Running 5 Instances

```powershell
# Start 5 Edge instances
.\start-multiple-edge-debug.ps1 5

# Update pom.xml forkCount to 5
# Then run tests
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=edge"
```

