# Troubleshooting Guide for chrome-devtools-mcp on Windows

This guide combines official chrome-devtools-mcp troubleshooting tips with Windows-specific solutions.

## General Tips (Official Recommendations)

### Test the MCP Server

Run this command to verify chrome-devtools-mcp works on your machine:

```powershell
npx chrome-devtools-mcp@latest --help
```

If this works, the package is functional.

### Check Node.js and npm Versions

Ensure your MCP client uses the same Node.js and npm version as your terminal:

```powershell
node --version
npm --version
```

**Required:** Node.js v20.19 or newer (latest maintenance LTS version)

### Use the -y Flag with npx

When configuring your MCP client, always use the `-y` argument to npx to auto-accept installation prompts:

```json
{
  "command": "npx",
  "args": ["-y", "chrome-devtools-mcp@latest"]
}
```

### Check IDE Output Logs

Find specific errors in the output of the chrome-devtools-mcp server. In most IDEs:
- **VS Code**: View > Output > Select your extension from dropdown
- **Cursor**: Similar to VS Code output panel
- **Codex**: Check the logs panel or output window
- **Cline**: Output panel in VS Code

## Common Error Messages

### Error: `[ERR_MODULE_NOT_FOUND]: Cannot find module ...`

**Cause:** Non-supported Node.js version or corrupted npm/npx cache.

**Solution:**

1. Clear the npx cache:
   ```powershell
   Remove-Item -Recurse -Force $env:LOCALAPPDATA\npm-cache\_npx -ErrorAction SilentlyContinue
   ```

2. Clear npm cache:
   ```powershell
   npm cache clean --force
   ```

3. Verify Node.js version:
   ```powershell
   node --version
   ```
   Should be v20.19 or newer.

4. Try running again:
   ```powershell
   npx chrome-devtools-mcp@latest --help
   ```

### Error: `Target closed`

**Cause:** Browser could not be started or was unexpectedly closed.

**Solutions:**

1. Close all Chrome instances:
   ```powershell
   taskkill /F /IM chrome.exe
   ```

2. Verify Chrome is installed:
   ```powershell
   Test-Path "C:\Program Files\Google\Chrome\Application\chrome.exe"
   ```

3. Ensure you have the latest stable Chrome installed from https://www.google.com/chrome/

4. Check if your system meets Chrome's requirements:
   - Windows 10 or 11
   - Sufficient RAM and disk space
   - Not running in restricted environment

5. Try running Chrome manually first:
   ```powershell
   & "C:\Program Files\Google\Chrome\Application\chrome.exe"
   ```

### Error: Port 9222 already in use

**Symptom:** Connection fails when using `--browser-url=http://localhost:9222`

**Solution:**

1. Check what's using the port:
   ```powershell
   netstat -ano | findstr :9222
   ```

2. Kill the process using that port:
   ```powershell
   taskkill /F /IM chrome.exe
   ```

3. If something else is using port 9222, use a different port:
   ```powershell
   & "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9223 --user-data-dir="%TEMP%\chrome-profile-stable"
   ```

   Update your config to use the new port:
   ```toml
   args = ["-y", "chrome-devtools-mcp@latest", "--browser-url=http://localhost:9223"]
   ```

### Error: Cannot connect to Chrome

**Symptom:** MCP server can't connect to running Chrome instance

**Solution:**

1. Verify Chrome is running with remote debugging:
   ```powershell
   Invoke-WebRequest -Uri "http://localhost:9222/json/version" -UseBasicParsing
   ```

2. If this fails, Chrome isn't properly configured. Start it correctly:
   ```powershell
   & "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9222 --user-data-dir="%TEMP%\chrome-profile-stable"
   ```

3. Wait 3-5 seconds, then test again:
   ```powershell
   Invoke-WebRequest -Uri "http://localhost:9222/json/version"
   ```

### Error: `Host header validation failed`

**Symptom:** Remote debugging between VM and host fails

**Official Solution (from chrome-devtools-mcp docs):**

When connecting DevTools inside a VM to Chrome running on the host, any domain is rejected by Chrome because of host header validation. Tunnel the port over SSH:

```bash
ssh -N -L 127.0.0.1:9222:127.0.0.1:9222 <user>@<host-ip>
```

Point the MCP connection inside the VM to `http://127.0.0.1:9222`.

**Windows-specific solution:**

Use port forwarding:
```powershell
netsh interface portproxy add v4tov4 listenport=9222 listenaddress=127.0.0.1 connectport=9222 connectaddress=<host-ip>
```

### Error: Timeout connecting to MCP server

**Symptom:** IDE reports MCP server startup timeout

**Solution:**

1. Increase timeout in your config:
   ```toml
   startup_timeout_ms = 60000
   ```

2. Check if antivirus is blocking Node.js:
   - Temporarily disable antivirus
   - Add Node.js to antivirus exceptions

3. Verify npx works:
   ```powershell
   npx -y chrome-devtools-mcp@latest --help
   ```

4. Check Windows Firewall:
   ```powershell
   Get-NetFirewallRule | Where-Object {$_.DisplayName -like "*Node*"}
   ```

## Windows-Specific Issues

### Issue: PowerShell Execution Policy

**Symptom:** Scripts won't run, "execution of scripts is disabled"

**Solution:**

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Issue: Path not found errors

**Symptom:** "Cannot find path" or similar path errors

**Solution:**

1. Verify the path exists:
   ```powershell
   Get-Command chrome-devtools-mcp
   ```

2. If using global installation, check npm prefix:
   ```powershell
   npm config get prefix
   ```

3. Add npm global bin to PATH if needed:
   ```powershell
   $npmPath = npm config get prefix
   [Environment]::SetEnvironmentVariable("Path", $env:Path + ";$npmPath", "User")
   ```

### Issue: Chrome won't start on Windows Server

**Symptom:** Chrome fails to launch on Windows Server editions

**Solution:**

1. Install required Windows Features:
   ```powershell
   Install-WindowsFeature -Name Desktop-Experience
   ```

2. Or use headless mode:
   ```toml
   args = ["-y", "chrome-devtools-mcp@latest", "--headless=true"]
   ```

### Issue: User data directory permission denied

**Symptom:** Cannot create or access user data directory

**Solution:**

1. Use a directory you have write access to:
   ```powershell
   & "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9222 --user-data-dir="$env:USERPROFILE\ChromeDebug"
   ```

2. Or use the `--isolated` flag (auto-cleanup):
   ```toml
   args = ["-y", "chrome-devtools-mcp@latest", "--isolated=true"]
   ```

## Configuration Issues

### Issue: TOML syntax errors

**Symptom:** Config file not parsed correctly

**Solution:**

Ensure proper TOML syntax:
- Use double backslashes in Windows paths: `C:\\Users\\...`
- Strings in quotes: `"value"`
- Arrays with brackets: `["item1", "item2"]`

Example:
```toml
command = "npx"
args = ["-y", "chrome-devtools-mcp@latest", "--browser-url=http://localhost:9222"]
```

### Issue: JSON syntax errors

**Symptom:** JSON config not valid

**Solution:**

Validate JSON:
- Use double quotes only: `"key": "value"`
- Escape backslashes: `"C:\\Users\\..."`
- No trailing commas

Example:
```json
{
  "command": "npx",
  "args": ["-y", "chrome-devtools-mcp@latest"]
}
```

### Issue: npx vs global installation confusion

**Decision guide:**

**Use npx (RECOMMENDED):**
- ✓ Always uses latest version
- ✓ No global installation needed
- ✓ Official recommendation
- ✓ Works in sandboxed environments

```toml
command = "npx"
args = ["-y", "chrome-devtools-mcp@latest"]
```

**Use global installation:**
- ✓ Faster startup (no download)
- ✓ Works offline
- ✓ Specific version control
- ✗ Must manually update

```toml
command = "C:\\Users\\<USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd"
args = ["--browser-url=http://localhost:9222"]
```

## IDE-Specific Issues

### Codex IDE

**Issue:** MCP server not detected

**Solution:**

1. Verify config location:
   ```powershell
   Test-Path "$env:USERPROFILE\.codex\config.toml"
   ```

2. Check config syntax:
   ```powershell
   Get-Content "$env:USERPROFILE\.codex\config.toml"
   ```

3. Restart Codex completely (not just reload)

### Cursor IDE

**Issue:** MCP server connection failed

**Solution:**

1. Check Cursor's MCP settings panel
2. Verify config file location (may vary by version)
3. Check Cursor output panel for errors
4. Restart Cursor after config changes

### Continue.dev / Cline

**Issue:** Extension doesn't detect MCP server

**Solution:**

1. Reload VS Code window:
   - Press Ctrl+Shift+P
   - Type "Reload Window"
   - Press Enter

2. Check extension output:
   - View > Output
   - Select extension from dropdown

3. Verify config file is valid JSON:
   ```powershell
   Get-Content "$env:USERPROFILE\.continue\config.json" | ConvertFrom-Json
   ```

## Performance Issues

### Issue: Chrome uses too much memory

**Solution:**

1. Use `--isolated` flag (temporary profile):
   ```toml
   args = ["-y", "chrome-devtools-mcp@latest", "--isolated=true"]
   ```

2. Limit viewport size:
   ```toml
   args = ["-y", "chrome-devtools-mcp@latest", "--viewport=1280x720"]
   ```

3. Close unused tabs programmatically

### Issue: MCP server is slow to start

**Solution:**

1. Use global installation instead of npx:
   ```powershell
   npm install -g chrome-devtools-mcp
   ```

2. Increase timeout:
   ```toml
   startup_timeout_ms = 60000
   ```

3. Disable unnecessary tool categories:
   ```toml
   args = ["-y", "chrome-devtools-mcp@latest", "--categoryPerformance=false"]
   ```

## Network Issues

### Issue: Proxy blocking connections

**Solution:**

Configure Chrome to use your proxy:

```toml
args = [
  "-y",
  "chrome-devtools-mcp@latest",
  "--proxyServer=http://proxy.example.com:8080"
]
```

### Issue: Firewall blocking localhost

**Solution:**

1. Allow Node.js through firewall:
   ```powershell
   New-NetFirewallRule -DisplayName "Node.js" -Direction Inbound -Program "C:\Program Files\nodejs\node.exe" -Action Allow
   ```

2. Or temporarily disable firewall for testing:
   ```powershell
   Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled False
   ```

   **Remember to re-enable:**
   ```powershell
   Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True
   ```

## Debugging Tips

### Enable Verbose Logging

1. Set environment variable:
   ```powershell
   $env:DEBUG = "*"
   ```

2. Run with log file:
   ```toml
   args = [
     "-y",
     "chrome-devtools-mcp@latest",
     "--logFile=C:\\temp\\mcp-debug.log"
   ]
   ```

3. Check the log:
   ```powershell
   Get-Content C:\temp\mcp-debug.log -Tail 50
   ```

### Test Chrome Connection Manually

```powershell
# Start Chrome
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9222 --user-data-dir="%TEMP%\chrome-test"

# Wait a few seconds
Start-Sleep -Seconds 3

# Test connection
Invoke-WebRequest -Uri "http://localhost:9222/json/version"

# Test with chrome-devtools-mcp
npx -y chrome-devtools-mcp@latest --browser-url=http://localhost:9222
```

### Verify All Prerequisites

Run this complete check:

```powershell
# Check Node.js version (should be 20.19+)
Write-Host "Node.js version:"
node --version

# Check npm
Write-Host "`nnpm version:"
npm --version

# Check Chrome installation
Write-Host "`nChrome installed:"
Test-Path "C:\Program Files\Google\Chrome\Application\chrome.exe"

# Check npx works
Write-Host "`nTesting npx:"
npx -y chrome-devtools-mcp@latest --help

# Test Chrome can start
Write-Host "`nTesting Chrome:"
$chromeProcess = Start-Process "C:\Program Files\Google\Chrome\Application\chrome.exe" -ArgumentList "--remote-debugging-port=9223","--user-data-dir=$env:TEMP\test-chrome" -PassThru
Start-Sleep -Seconds 3
Invoke-WebRequest -Uri "http://localhost:9223/json/version"
Stop-Process -Id $chromeProcess.Id -Force

Write-Host "`nAll checks complete!"
```

## Getting More Help

### Official Resources

- Official Troubleshooting: https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/main/docs/troubleshooting.md
- Tool Reference: https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/main/docs/tool-reference.md
- GitHub Issues: https://github.com/ChromeDevTools/chrome-devtools-mcp/issues
- npm Package: https://www.npmjs.com/package/chrome-devtools-mcp

### Reporting Issues

When reporting issues, include:

1. Windows version:
   ```powershell
   winver
   ```

2. Node.js and npm versions:
   ```powershell
   node --version; npm --version
   ```

3. Chrome version (visit chrome://version)

4. Your configuration file (redact sensitive info)

5. Error messages from IDE output panel

6. Debug log if possible:
   ```powershell
   $env:DEBUG = "*"
   npx -y chrome-devtools-mcp@latest --help > debug.log 2>&1
   ```

### Community Support

- Check existing GitHub issues first
- Search closed issues for solutions
- Provide complete reproduction steps
- Include all version information
- Share relevant log excerpts

## Quick Reference Commands

```powershell
# Test npx
npx -y chrome-devtools-mcp@latest --help

# Clear cache
npm cache clean --force
Remove-Item -Recurse -Force $env:LOCALAPPDATA\npm-cache\_npx -ErrorAction SilentlyContinue

# Kill Chrome
taskkill /F /IM chrome.exe

# Start Chrome with debugging
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9222 --user-data-dir="%TEMP%\chrome-profile-stable"

# Test connection
Invoke-WebRequest -Uri "http://localhost:9222/json/version"

# Check port usage
netstat -ano | findstr :9222

# View logs (if using --logFile)
Get-Content C:\path\to\logfile.log -Tail 50 -Wait
```
