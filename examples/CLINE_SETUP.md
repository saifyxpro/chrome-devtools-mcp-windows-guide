# Cline (formerly Claude Dev) Configuration for chrome-devtools-mcp
#
# Cline is a VS Code extension that supports MCP servers.
# Configuration file location:
#   %USERPROFILE%\.cline\mcp_settings.json
#   or within VS Code settings
#
# IMPORTANT: Replace <YOUR_USER> with your actual Windows username.

## Method 1: Using Cline's MCP Settings File

Create or edit: `%USERPROFILE%\.cline\mcp_settings.json`

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": [
        "--browser-url",
        "http://localhost:9222"
      ],
      "env": {
        "SystemRoot": "C:\\Windows",
        "PROGRAMFILES": "C:\\Program Files"
      }
    }
  }
}
```

## Method 2: Using VS Code Settings

1. Open VS Code Command Palette (Ctrl+Shift+P)
2. Search for "Cline: Open MCP Settings"
3. Add the chrome-devtools server configuration

Or edit VS Code settings.json:

```json
{
  "cline.mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    }
  }
}
```

## Setup Steps:

1. Install Cline extension in VS Code from the marketplace

2. Install chrome-devtools-mcp globally:
   ```powershell
   npm install -g chrome-devtools-mcp
   ```

3. Find your Windows username:
   ```powershell
   echo $env:USERNAME
   ```

4. Create the MCP settings file and replace <YOUR_USER>

5. Start Chrome with remote debugging:
   ```powershell
   .\scripts\Start-Chrome-Debug.ps1
   ```

6. Reload VS Code window

7. Open Cline panel and verify MCP server is connected

## Testing the Connection:

Open Cline chat and try:

```
What MCP servers are connected?
```

```
Open https://example.com in the browser and inspect the page title.
```

```
Navigate to https://github.com and take a screenshot.
```

## Headless Mode Configuration:

For automated headless Chrome:

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": [
        "--headless=new",
        "--isolated=true"
      ]
    }
  }
}
```

Note: Some websites detect and block headless browsers.

## Using npx Instead of Global Install:

If you prefer not to install chrome-devtools-mcp globally:

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "npx",
      "args": [
        "chrome-devtools-mcp",
        "--browser-url",
        "http://localhost:9222"
      ]
    }
  }
}
```

## Troubleshooting:

### MCP Server Not Connecting

1. Check Cline output panel for error messages
2. Verify Chrome is running with debugging enabled:
   ```
   http://localhost:9222/json/version
   ```
3. Ensure the path to chrome-devtools-mcp.cmd is correct:
   ```powershell
   Get-Command chrome-devtools-mcp
   ```

### Path Issues

Windows paths in JSON require double backslashes:
- Correct: `C:\\Users\\John\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd`
- Incorrect: `C:\Users\John\AppData\Roaming\npm\chrome-devtools-mcp.cmd`

### Chrome Not Starting

Kill existing Chrome processes:
```powershell
taskkill /F /IM chrome.exe
```

Then restart with the provided script:
```powershell
.\scripts\Start-Chrome-Debug.ps1
```

## Advanced Configuration:

### Custom Chrome Port

If you need to use a different port:

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": [
        "--browser-url",
        "http://localhost:9223"
      ]
    }
  }
}
```

Start Chrome on that port:
```powershell
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9223 --user-data-dir=C:\chrome-debug
```

### Multiple MCP Servers

You can configure multiple MCP servers in Cline:

```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    },
    "another-server": {
      "command": "path\\to\\another-mcp-server.cmd",
      "args": []
    }
  }
}
```

## Security Notes:

- Never expose port 9222 to external networks
- Only use on localhost (127.0.0.1)
- Use separate Chrome profile for testing (--user-data-dir)
- Clear browser data after automation sessions
- Respect website terms of service and anti-bot protections

## Getting Help:

If you encounter issues:
1. Check Cline extension documentation
2. Review chrome-devtools-mcp npm package docs
3. Refer to the main USAGE.md guide in this repository
4. Report issues on GitHub with detailed error messages
