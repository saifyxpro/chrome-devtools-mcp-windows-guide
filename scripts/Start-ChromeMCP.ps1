#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Start Chrome in headless mode with remote debugging and launch chrome-devtools-mcp server.

.DESCRIPTION
    This script performs the following actions:
    1. Terminates any running Chrome processes
    2. Launches Chrome in modern headless mode (no visible window)
    3. Enables remote debugging on port 9222
    4. Starts the chrome-devtools-mcp server attached to the browser

    Use this mode for automated tasks on websites without anti-bot protection.
    Note that many modern websites can detect headless browsers and may block access.

.NOTES
    File Name      : Start-ChromeMCP.ps1
    Author         : chrome-devtools-mcp-windows-setup
    Prerequisite   : Chrome, Node.js, chrome-devtools-mcp installed globally
    
.EXAMPLE
    .\Start-ChromeMCP.ps1
    
    Starts Chrome in headless mode with debugging and launches MCP server.

.LINK
    https://github.com/your-repo/chrome-devtools-mcp-windows-setup
#>

# Stop any currently running Chrome instances
Write-Host "Stopping any running Chrome instances..." -ForegroundColor Yellow
taskkill /F /IM chrome.exe *>$null 2>&1
Start-Sleep -Seconds 2

# Define Chrome executable path
$chromeExe = "C:\Program Files\Google\Chrome\Application\chrome.exe"

# Verify Chrome exists
if (-not (Test-Path $chromeExe)) {
    Write-Host "ERROR: Chrome not found at $chromeExe" -ForegroundColor Red
    Write-Host "Please verify Chrome installation path and update this script." -ForegroundColor Red
    exit 1
}

# Define user data directory
$userData = "C:\chrome-debug"

# Launch Chrome in modern headless mode
Write-Host "Launching Chrome in headless mode with remote debugging on port 9222..." -ForegroundColor Green
Write-Host "User data directory: $userData" -ForegroundColor Cyan

Start-Process $chromeExe -ArgumentList `
    "--remote-debugging-port=9222", `
    "--user-data-dir=$userData", `
    "--headless=new", `
    "--disable-gpu", `
    "--no-sandbox"

# Wait for Chrome to initialize
Write-Host "Waiting for Chrome to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Verify Chrome debugging port is active
try {
    $response = Invoke-WebRequest -Uri "http://localhost:9222/json/version" -UseBasicParsing -TimeoutSec 5
    Write-Host "Chrome debugging port is active." -ForegroundColor Green
} catch {
    Write-Host "WARNING: Could not verify Chrome debugging port." -ForegroundColor Yellow
    Write-Host "Chrome may still be starting. Check manually: http://localhost:9222/json/version" -ForegroundColor Yellow
}

# Define path to chrome-devtools-mcp
# IMPORTANT: Replace <YOUR_USER> with your actual Windows username
$mcpCmd = "C:\Users\<YOUR_USER>\AppData\Roaming\npm\chrome-devtools-mcp.cmd"

# Verify MCP command exists
if (-not (Test-Path $mcpCmd)) {
    Write-Host "ERROR: chrome-devtools-mcp.cmd not found at $mcpCmd" -ForegroundColor Red
    Write-Host "Update the path in this script or install globally:" -ForegroundColor Yellow
    Write-Host "  npm install -g chrome-devtools-mcp" -ForegroundColor Cyan
    exit 1
}

# Start chrome-devtools-mcp server
Write-Host "Starting chrome-devtools-mcp server..." -ForegroundColor Green

Start-Process $mcpCmd -ArgumentList `
    "--browser-url", "http://localhost:9222", `
    "--headless=true", `
    "--isolated=true"

Start-Sleep -Seconds 2

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "Headless Chrome + MCP Server Started" -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Chrome is running in headless mode on port 9222" -ForegroundColor White
Write-Host "MCP server is ready to accept AI assistant commands." -ForegroundColor White
Write-Host ""
Write-Host "IMPORTANT: Many websites detect headless browsers." -ForegroundColor Yellow
Write-Host "If you encounter access issues, use Start-Chrome-Debug.ps1 instead." -ForegroundColor Yellow
Write-Host ""
Write-Host "Verify the connection:" -ForegroundColor White
Write-Host "  http://localhost:9222/json/version" -ForegroundColor Cyan
Write-Host ""
Write-Host "To stop all processes:" -ForegroundColor White
Write-Host "  taskkill /F /IM chrome.exe" -ForegroundColor Cyan
Write-Host "  taskkill /F /IM node.exe" -ForegroundColor Cyan
Write-Host ""
