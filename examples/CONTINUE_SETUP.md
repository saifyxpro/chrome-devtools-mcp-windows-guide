# Continue.dev Configuration Guide for chrome-devtools-mcp
#
# Continue.dev is a VS Code extension that supports MCP servers.
# It uses a JSON configuration file.
#
# Configuration file location:
#   %USERPROFILE%\.continue\config.json
#   or within VS Code settings
#
# IMPORTANT: Replace <YOUR_USER> with your actual Windows username.

## Method 1: Using Continue's config.json

Create or edit: `%USERPROFILE%\.continue\config.json`

Add this configuration:

```json
{
  "models": [
    {
      "title": "GPT-5",
      "provider": "openai",
      "model": "gpt-5",
      "apiKey": "your-api-key-here"
    }
  ],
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

1. Open VS Code Settings (Ctrl+,)
2. Search for "Continue"
3. Click "Edit in settings.json"
4. Add the MCP server configuration:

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

## Setup Steps:

1. Install Continue.dev extension in VS Code
2. Install chrome-devtools-mcp globally:
   ```
   npm install -g chrome-devtools-mcp
   ```

3. Replace <YOUR_USER> with your Windows username in the config

4. Start Chrome with debugging:
   ```
   .\scripts\Start-Chrome-Debug.ps1
   ```

5. Reload VS Code window (Ctrl+Shift+P > "Reload Window")

6. Test the connection with Continue.dev

## Verification:

- Open Continue.dev panel in VS Code
- Ask: "What MCP servers are available?"
- Try: "Open https://example.com and tell me the page title"

## Troubleshooting:

If Continue.dev doesn't detect the MCP server:

1. Check the Continue.dev output panel for errors
2. Verify Chrome is running on port 9222
3. Ensure the path to chrome-devtools-mcp.cmd is correct
4. Restart VS Code completely

## Alternative: Using npx

If you prefer not to install globally, use npx:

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

## Headless Mode Configuration:

For headless Chrome with Continue.dev:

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

Start headless Chrome separately:
```
.\scripts\Start-ChromeMCP.ps1
```
