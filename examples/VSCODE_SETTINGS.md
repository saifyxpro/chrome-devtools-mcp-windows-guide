# VS Code Settings Configuration for MCP-Compatible Extensions
#
# This file shows how to configure chrome-devtools-mcp in VS Code's
# settings.json for various AI coding extensions.
#
# Location: %APPDATA%\Code\User\settings.json
# Or: Ctrl+Shift+P > "Preferences: Open User Settings (JSON)"
#
# IMPORTANT: Replace <YOUR_USER> with your actual Windows username.

## For Continue.dev Extension

```json
{
  "continue.mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"],
      "env": {
        "SystemRoot": "C:\\Windows",
        "PROGRAMFILES": "C:\\Program Files"
      }
    }
  }
}
```

## For Cline Extension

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

## For Roo Coder Extension

```json
{
  "roocoder.mcp.servers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"],
      "timeout": 30000
    }
  }
}
```

## For Aider Extension

```json
{
  "aider.mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    }
  }
}
```

## Generic MCP Extension Configuration

If your extension uses a generic MCP configuration format:

```json
{
  "mcp.servers": {
    "chrome-devtools": {
      "type": "stdio",
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"],
      "env": {
        "SystemRoot": "C:\\Windows",
        "PROGRAMFILES": "C:\\Program Files"
      }
    }
  }
}
```

## Complete Example Settings File

Here's a complete settings.json with multiple extensions configured:

```json
{
  "editor.fontSize": 14,
  "workbench.colorTheme": "Default Dark+",
  
  "continue.mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    }
  },
  
  "cline.mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    }
  },
  
  "roocoder.mcp.servers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    }
  }
}
```

## Using npx Instead of Global Installation

For any extension, you can use npx to avoid global installation:

```json
{
  "continue.mcpServers": {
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

## Headless Mode Configuration

For headless Chrome (no visible window):

```json
{
  "continue.mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--headless=new", "--isolated=true"]
    }
  }
}
```

## Setup Instructions:

1. Open VS Code
2. Press Ctrl+Shift+P
3. Type "Preferences: Open User Settings (JSON)"
4. Add the appropriate configuration for your extension
5. Replace <YOUR_USER> with your Windows username
6. Save the file
7. Reload VS Code window (Ctrl+Shift+P > "Reload Window")

## Finding Your Windows Username:

Open PowerShell and run:
```powershell
echo $env:USERNAME
```

## Verifying chrome-devtools-mcp Path:

```powershell
Get-Command chrome-devtools-mcp
```

This shows the actual installation path.

## Starting Chrome with Remote Debugging:

Before using the MCP server, start Chrome:

```powershell
.\scripts\Start-Chrome-Debug.ps1
```

Or manually:
```powershell
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9222 --user-data-dir=C:\chrome-debug
```

## Verifying the Connection:

Open this URL in any browser:
```
http://localhost:9222/json/version
```

You should see Chrome version information in JSON format.

## Common Issues:

### Extension Can't Find MCP Server

- Check the command path is correct (double backslashes)
- Ensure chrome-devtools-mcp is installed globally
- Verify the extension supports MCP protocol

### Connection Timeouts

- Increase timeout in configuration (if supported)
- Ensure Chrome is running before starting the extension
- Check Windows Firewall isn't blocking localhost

### Path Errors

Windows paths in JSON must use double backslashes:
- ✓ Correct: `C:\\Users\\John\\file.cmd`
- ✗ Incorrect: `C:\Users\John\file.cmd`

## Extension-Specific Notes:

### Continue.dev
- Supports full MCP protocol
- Can manage server lifecycle automatically
- Check Continue.dev documentation for latest config format

### Cline
- Previously known as Claude Dev
- MCP support added in recent versions
- May require specific Cline version

### Roo Coder
- Newer extension with MCP support
- Configuration may vary by version
- Check marketplace page for updates

### Aider
- Command-line tool with VS Code extension
- MCP integration may require additional setup
- Refer to Aider documentation

## Multiple Chrome Instances:

Run different MCP servers on different ports:

```json
{
  "continue.mcpServers": {
    "chrome-devtools-1": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    },
    "chrome-devtools-2": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9223"]
    }
  }
}
```

Start each Chrome instance on a different port.

## Security Reminders:

- Never expose debugging port to internet
- Use only on localhost (127.0.0.1)
- Clear browser data after testing
- Respect website terms of service
- Don't attempt to bypass anti-bot protections

## Getting Help:

For extension-specific issues:
1. Check the extension's documentation
2. Search VS Code marketplace reviews
3. Visit the extension's GitHub repository

For chrome-devtools-mcp issues:
1. Refer to docs/USAGE.md in this repository
2. Check npm package documentation
3. Report issues on GitHub
