# Running Tests in Parallel with Multiple Browsers (Edge, Chrome, Firefox)

This guide explains how to run tests in parallel across 3 Edge, 3 Chrome, and 3 Firefox instances.

## Overview

You can run tests across multiple browser types simultaneously:
- **3 Edge instances** - Ports 9222-9224
- **3 Chrome instances** - Ports 9225-9227  
- **3 Firefox instances** - Managed by Grid Node

## Quick Start

### Step 1: Start Grid Hub
```powershell
.\start-selenium-grid-hub-jar.ps1
```

### Step 2: Start Multiple Browser Instances
```powershell
.\start-multiple-browsers-debug.ps1 3 3 3
```

This starts:
- **3 Edge instances**: Ports 9222, 9223, 9224
- **3 Chrome instances**: Ports 9225, 9226, 9227
- **Firefox**: Will be managed by Grid Node

### Step 3: Start Grid Node
```powershell
.\start-selenium-grid-node-jar.ps1
```

### Step 4: Run Tests (Grid distributes across all browsers)
```powershell
.\run-tests-parallel-multi-browser.ps1 @smoke_login
```

## Port Configuration

| Browser | Instance | Debug Port | Profile Directory |
|---------|----------|------------|-------------------|
| Edge    | 1        | 9222       | C:/EdgeDebugProfile1 |
| Edge    | 2        | 9223       | C:/EdgeDebugProfile2 |
| Edge    | 3        | 9224       | C:/EdgeDebugProfile3 |
| Chrome  | 1        | 9225       | C:/ChromeDebugProfile1 |
| Chrome  | 2        | 9226       | C:/ChromeDebugProfile2 |
| Chrome  | 3        | 9227       | C:/ChromeDebugProfile3 |
| Firefox | 1-3      | N/A        | Managed by Grid |

## Complete Workflow

```powershell
# Terminal 1: Start Grid Hub
.\start-selenium-grid-hub-jar.ps1

# Terminal 2: Start 3 Edge + 3 Chrome instances
.\start-multiple-browsers-debug.ps1 3 3 3

# Terminal 3: Start Grid Node (handles Firefox)
.\start-selenium-grid-node-jar.ps1

# Terminal 4: Run Tests
.\run-tests-parallel-multi-browser.ps1 @smoke_login
```

## How It Works

Selenium Grid automatically distributes tests across all available browsers:

```
Test 1 → Grid Hub → Edge Instance 1 (Port 9222)
Test 2 → Grid Hub → Chrome Instance 1 (Port 9225)
Test 3 → Grid Hub → Firefox Instance 1
Test 4 → Grid Hub → Edge Instance 2 (Port 9223)
Test 5 → Grid Hub → Chrome Instance 2 (Port 9226)
Test 6 → Grid Hub → Firefox Instance 2
... and so on
```

## Manual Browser Startup

If you prefer to start browsers manually:

### Edge Instances
```powershell
# Edge 1
& "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9222 --user-data-dir="C:/EdgeDebugProfile1"

# Edge 2
& "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9223 --user-data-dir="C:/EdgeDebugProfile2"

# Edge 3
& "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --remote-debugging-port=9224 --user-data-dir="C:/EdgeDebugProfile3"
```

### Chrome Instances
```powershell
# Chrome 1
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9225 --user-data-dir="C:/ChromeDebugProfile1"

# Chrome 2
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9226 --user-data-dir="C:/ChromeDebugProfile2"

# Chrome 3
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9227 --user-data-dir="C:/ChromeDebugProfile3"
```

### Firefox
Firefox instances are managed automatically by Grid Node - no manual startup needed.

## Running Specific Browser Tests

### Run only Edge tests
```powershell
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=edge" "-Dcucumber.filter.tags=@smoke_login"
```

### Run only Chrome tests
```powershell
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=chrome" "-Dcucumber.filter.tags=@smoke_login"
```

### Run only Firefox tests
```powershell
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=firefox" "-Dcucumber.filter.tags=@smoke_login"
```

### Run all browsers (Grid distributes automatically)
```powershell
.\run-tests-parallel-multi-browser.ps1 @smoke_login
```

## Verifying Setup

1. **Check Grid Console:** http://localhost:4444/grid/console
   - Should show Edge, Chrome, and Firefox available
   - Multiple sessions can run simultaneously

2. **Check Task Manager:**
   - 3 Edge processes
   - 3 Chrome processes
   - Firefox processes (managed by Grid)

3. **Test Execution:**
   - Multiple browser windows should open
   - Tests run across different browsers simultaneously

## Stopping All Browsers

```powershell
# Stop all browser instances
Stop-Process -Name msedge,chrome,firefox -Force -ErrorAction SilentlyContinue

# Stop Grid Hub and Node
# Press Ctrl+C in their respective terminals
```

## Custom Configuration

### Different Browser Counts

Start 2 Edge, 5 Chrome, 1 Firefox:
```powershell
.\start-multiple-browsers-debug.ps1 2 5 1
```

### Different Port Ranges

Edit the script to use different starting ports if needed.

## Troubleshooting

### Issue: Chrome not found
- **Solution:** Update the Chrome path in the script to match your installation
- **Solution:** Or start Chrome instances manually

### Issue: Port conflicts
- **Solution:** Make sure previous browser instances are closed
- **Solution:** Use different port ranges

### Issue: Firefox not starting
- **Solution:** Grid Node manages Firefox automatically
- **Solution:** Check Grid Console to verify Firefox is available

### Issue: Tests not distributing evenly
- **Solution:** Grid distributes based on availability
- **Solution:** Check Grid Console for browser availability

## Performance Tips

1. **Resource Management:** 9 browser instances can be resource-intensive
2. **Monitor CPU/Memory:** Watch system resources during execution
3. **Use Appropriate Tags:** Filter tests for parallel execution
4. **Grid Load Balancing:** Grid automatically balances load across browsers

## Example: Running Different Test Suites

```powershell
# Run smoke tests across all browsers
.\run-tests-parallel-multi-browser.ps1 @smoke_login

# Run regression tests on Edge only
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=edge" "-Dcucumber.filter.tags=@regression"

# Run critical tests on Chrome only
.\mvnw.cmd test "-DgridHubUrl=http://localhost:4444" "-Dbrowser=chrome" "-Dcucumber.filter.tags=@critical"
```

