# Zed Editor Setup Guide for chrome-devtools-mcp

Zed is a modern code editor with MCP support. This guide shows how to configure chrome-devtools-mcp for use with Zed on Windows.

## Configuration File Location

Windows:
- `%USERPROFILE%\.config\zed\settings.json`
- or `%APPDATA%\Zed\settings.json`

Check Zed documentation for the exact location on your system.

## Installation Steps

1. Install Zed Editor from https://zed.dev/

2. Install chrome-devtools-mcp globally:
   ```powershell
   npm install -g chrome-devtools-mcp
   ```

3. Find your Windows username:
   ```powershell
   echo $env:USERNAME
   ```

4. Open Zed settings (Ctrl+,)

5. Copy the config.zed.json example and replace <YOUR_USER>

6. Start Chrome with debugging:
   ```powershell
   .\scripts\Start-Chrome-Debug.ps1
   ```

7. Restart Zed Editor

## Configuration Example

See `config.zed.json` for the complete configuration file.

## Alternative Configuration Format

Zed may also support LSP format:

```json
{
  "lsp": {
    "chrome-devtools-mcp": {
      "binary": {
        "path": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
        "arguments": ["--browser-url", "http://localhost:9222"]
      }
    }
  }
}
```

## Testing

In Zed's assistant panel:

```
What context servers are available?
```

```
Open https://example.com and describe the page.
```

## Troubleshooting

1. Verify Chrome is running: http://localhost:9222/json/version
2. Check Zed output panel for errors
3. Ensure paths use double backslashes
4. Restart Zed after config changes

## Additional Resources

- Zed Documentation: https://zed.dev/docs
- MCP Protocol: https://modelcontextprotocol.io/
- This repository's USAGE.md
