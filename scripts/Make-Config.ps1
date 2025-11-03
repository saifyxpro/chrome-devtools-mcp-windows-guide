#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Automatically configure Codex IDE with chrome-devtools-mcp settings.

.DESCRIPTION
    This helper script automates the configuration process by:
    1. Detecting your Windows username automatically
    2. Copying the selected example config file to the Codex config directory
    3. Replacing the <YOUR_USER> placeholder with your actual username
    4. Creating necessary directories if they don't exist

    This eliminates manual editing and potential path errors.

.PARAMETER ConfigType
    Type of configuration to use: 'headful' or 'headless'
    Default is 'headful' (recommended for most users)

.NOTES
    File Name      : Make-Config.ps1
    Author         : chrome-devtools-mcp-windows-setup
    Prerequisite   : Example config files in ../examples/
    
.EXAMPLE
    .\Make-Config.ps1
    
    Creates headful configuration (default)

.EXAMPLE
    .\Make-Config.ps1 -ConfigType headless
    
    Creates headless configuration

.LINK
    https://github.com/your-repo/chrome-devtools-mcp-windows-setup
#>

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet('headful', 'headless')]
    [string]$ConfigType = 'headful'
)

# Get the current Windows username
$username = $env:USERNAME
Write-Host "Detected Windows username: $username" -ForegroundColor Cyan

# Determine script directory and repository root
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptDir

# Define source config file based on type
$sourceConfig = Join-Path $repoRoot "examples\config.$ConfigType.toml"

# Verify source file exists
if (-not (Test-Path $sourceConfig)) {
    Write-Host "ERROR: Source config file not found: $sourceConfig" -ForegroundColor Red
    Write-Host "Please ensure you are running this script from the repository directory." -ForegroundColor Yellow
    exit 1
}

# Define Codex config directory and file
$codexConfigDir = Join-Path $env:USERPROFILE ".codex"
$codexConfigFile = Join-Path $codexConfigDir "config.toml"

# Create Codex config directory if it doesn't exist
if (-not (Test-Path $codexConfigDir)) {
    Write-Host "Creating Codex config directory: $codexConfigDir" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $codexConfigDir -Force | Out-Null
}

# Backup existing config if present
if (Test-Path $codexConfigFile) {
    $backupFile = "$codexConfigFile.backup." + (Get-Date -Format "yyyyMMdd-HHmmss")
    Write-Host "Backing up existing config to: $backupFile" -ForegroundColor Yellow
    Copy-Item $codexConfigFile $backupFile
}

# Read source config content
Write-Host "Reading source config: $sourceConfig" -ForegroundColor Green
$configContent = Get-Content $sourceConfig -Raw

# Replace placeholder with actual username
Write-Host "Replacing <YOUR_USER> with $username..." -ForegroundColor Green
$configContent = $configContent -replace '<YOUR_USER>', $username

# Write updated config to Codex directory
Write-Host "Writing config to: $codexConfigFile" -ForegroundColor Green
Set-Content -Path $codexConfigFile -Value $configContent -Encoding UTF8

# Verify the chrome-devtools-mcp command path
$mcpCmdPath = "C:\Users\$username\AppData\Roaming\npm\chrome-devtools-mcp.cmd"

if (Test-Path $mcpCmdPath) {
    Write-Host "Verified: chrome-devtools-mcp.cmd found at expected location" -ForegroundColor Green
} else {
    Write-Host "WARNING: chrome-devtools-mcp.cmd not found at:" -ForegroundColor Yellow
    Write-Host "  $mcpCmdPath" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Please ensure chrome-devtools-mcp is installed globally:" -ForegroundColor Yellow
    Write-Host "  npm install -g chrome-devtools-mcp" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Or check your npm global installation path:" -ForegroundColor Yellow
    Write-Host "  npm config get prefix" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host "Codex Configuration Complete" -ForegroundColor Green
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Configuration type: $ConfigType" -ForegroundColor White
Write-Host "Config file: $codexConfigFile" -ForegroundColor White
Write-Host "Username: $username" -ForegroundColor White
Write-Host ""

if ($ConfigType -eq 'headful') {
    Write-Host "Next steps for HEADFUL mode:" -ForegroundColor Yellow
    Write-Host "1. Start Chrome with debugging:" -ForegroundColor White
    Write-Host "   .\scripts\Start-Chrome-Debug.ps1" -ForegroundColor Cyan
    Write-Host "2. Restart Codex IDE" -ForegroundColor White
    Write-Host "3. Test with: 'Open https://example.com and inspect the page'" -ForegroundColor White
} else {
    Write-Host "Next steps for HEADLESS mode:" -ForegroundColor Yellow
    Write-Host "1. Start headless Chrome with MCP:" -ForegroundColor White
    Write-Host "   .\scripts\Start-ChromeMCP.ps1" -ForegroundColor Cyan
    Write-Host "2. Restart Codex IDE" -ForegroundColor White
    Write-Host "3. Note: Some websites may block headless browsers" -ForegroundColor White
}

Write-Host ""
Write-Host "For other IDEs (Cursor, Windsurf, Continue.dev):" -ForegroundColor Yellow
Write-Host "  - Refer to docs/USAGE.md for IDE-specific configuration" -ForegroundColor White
Write-Host "  - Use the generated config.toml as a reference" -ForegroundColor White
Write-Host ""
Write-Host "To switch between headful and headless modes:" -ForegroundColor Yellow
Write-Host "  .\scripts\Make-Config.ps1 -ConfigType headless" -ForegroundColor Cyan
Write-Host "  .\scripts\Make-Config.ps1 -ConfigType headful" -ForegroundColor Cyan
Write-Host ""
