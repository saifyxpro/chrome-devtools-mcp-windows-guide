#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Start Chrome in headful mode with remote debugging and launch chrome-devtools-mcp server.

.DESCRIPTION
    This script performs the following actions:
    1. Terminates any running Chrome processes to ensure clean startup
    2. Launches Chrome with a visible window (headful mode)
    3. Enables remote debugging on port 9222
    4. Uses a separate user data directory to avoid conflicts
    5. Starts the chrome-devtools-mcp server attached to the browser

    Use this mode when working with websites that have anti-bot protection
    such as Cloudflare, reCAPTCHA, or other verification systems.
    You can manually interact with Chrome to complete challenges.

.NOTES
    File Name      : Start-Chrome-Debug.ps1
    Author         : chrome-devtools-mcp-windows-setup
    Prerequisite   : Chrome, Node.js, chrome-devtools-mcp installed globally
    
.EXAMPLE
    .\Start-Chrome-Debug.ps1
    
    Starts Chrome in headful mode with debugging enabled and launches MCP server.

.LINK
    https://github.com/your-repo/chrome-devtools-mcp-windows-setup
#>

# Stop any currently running Chrome instances
Write-Host "Stopping any running Chrome instances..." -ForegroundColor Yellow
taskkill /F /IM chrome.exe *>$null 2>&1
Start-Sleep -Seconds 2

# Define Chrome executable path
$chromeExe = "C:\Program Files\Google\Chrome\Application\chrome.exe"

# Verify Chrome exists at expected location
if (-not (Test-Path $chromeExe)) {
    Write-Host "ERROR: Chrome not found at $chromeExe" -ForegroundColor Red
    Write-Host "Please verify Chrome installation path and update this script if needed." -ForegroundColor Red
    exit 1
}

# Define user data directory for debugging session
# Using a separate profile avoids conflicts with your regular Chrome profile
$userData = "C:\chrome-debug"

# Launch Chrome with remote debugging enabled
Write-Host "Launching Chrome (headful mode) with remote debugging on port 9222..." -ForegroundColor Green
Write-Host "User data directory: $userData" -ForegroundColor Cyan

Start-Process $chromeExe -ArgumentList `
    "--remote-debugging-port=9222", `
    "--user-data-dir=$userData", `
    "--new-window"

# Wait for Chrome to initialize
Write-Host "Waiting for Chrome to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# Verify Chrome is accepting connections
try {
    $response = Invoke-WebRequest -Uri "http://localhost:9222/json/version" -UseBasicParsing -TimeoutSec 5
    Write-Host "Chrome debugging port is active." -ForegroundColor Green
} catch {
    Write-Host "WARNING: Could not verify Chrome debugging port. Continuing anyway..." -ForegroundColor Yellow
}

# Define path to chrome-devtools-mcp
# IMPORTANT: Replace <YOUR_USER> with your actual Windows username
$mcpCmd = "C:\Users\<YOUR_USER>\AppData\Roaming\npm\chrome-devtools-mcp.cmd"

# Verify MCP command exists
if (-not (Test-Path $mcpCmd)) {
    Write-Host "ERROR: chrome-devtools-mcp.cmd not found at $mcpCmd" -ForegroundColor Red
    Write-Host "Please update the path in this script or install chrome-devtools-mcp globally:" -ForegroundColor Yellow
    Write-Host "  npm install -g chrome-devtools-mcp" -ForegroundColor Cyan
    exit 1
}

# Start chrome-devtools-mcp server
Write-Host "Starting chrome-devtools-mcp server..." -ForegroundColor Green

Start-Process $mcpCmd -ArgumentList `
    "--browser-url", "http://localhost:9222", `
    "--headless=false", `
    "--isolated=true"

Start-Sleep -Seconds 2

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "Chrome DevTools MCP Server Started Successfully" -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Chrome is running with remote debugging on port 9222" -ForegroundColor White
Write-Host "You can now use your AI assistant to control the browser." -ForegroundColor White
Write-Host ""
Write-Host "If you encounter Cloudflare or CAPTCHA challenges:" -ForegroundColor Yellow
Write-Host "  - Complete the verification in the opened Chrome window" -ForegroundColor Yellow
Write-Host "  - Do not attempt to bypass automated protection systems" -ForegroundColor Yellow
Write-Host ""
Write-Host "To verify the connection, visit:" -ForegroundColor White
Write-Host "  http://localhost:9222/json/version" -ForegroundColor Cyan
Write-Host ""
Write-Host "To stop Chrome and MCP server:" -ForegroundColor White
Write-Host "  taskkill /F /IM chrome.exe" -ForegroundColor Cyan
Write-Host "  taskkill /F /IM node.exe" -ForegroundColor Cyan
Write-Host ""
