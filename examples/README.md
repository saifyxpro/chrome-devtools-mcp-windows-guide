# Configuration Examples Directory

This directory contains configuration files and setup guides for various IDEs and AI coding assistants that support the Model Context Protocol (MCP) on Windows.

## Quick Reference

### Configuration Files

| File | IDE/Extension | Type | Description |
|------|---------------|------|-------------|
| `config.headful.toml` | Codex IDE | TOML | Headful Chrome configuration |
| `config.headless.toml` | Codex IDE | TOML | Headless Chrome configuration |
| `config.cursor.toml` | Cursor IDE | TOML | Cursor-specific configuration |
| `config.windsurf.toml` | Windsurf IDE | TOML | Windsurf-specific configuration |
| `config.continue.json` | Continue.dev (VS Code) | JSON | Continue extension config |
| `config.cline.json` | Cline (VS Code) | JSON | Cline extension config |
| `config.zed.json` | Zed Editor | JSON | Zed editor configuration |

### Setup Guides

| File | IDE/Extension | Description |
|------|---------------|-------------|
| `CONTINUE_SETUP.md` | Continue.dev | Complete setup instructions for Continue |
| `CLINE_SETUP.md` | Cline | Configuration guide for Cline extension |
| `VSCODE_SETTINGS.md` | VS Code Extensions | Generic VS Code settings for MCP |
| `ZED_SETUP.md` | Zed Editor | Zed editor configuration guide |

## Supported IDEs and Extensions

### Standalone IDEs

1. **Codex IDE**
   - File: `config.headful.toml` or `config.headless.toml`
   - Location: `%USERPROFILE%\.codex\config.toml`
   - Format: TOML

2. **Cursor IDE**
   - File: `config.cursor.toml`
   - Location: `%USERPROFILE%\.cursor\config.toml`
   - Format: TOML

3. **Windsurf IDE**
   - File: `config.windsurf.toml`
   - Location: `%USERPROFILE%\.windsurf\mcp_config.toml`
   - Format: TOML

4. **Zed Editor**
   - File: `config.zed.json`
   - Location: `%APPDATA%\Zed\settings.json`
   - Format: JSON
   - Guide: `ZED_SETUP.md`

### VS Code Extensions

1. **Continue.dev**
   - File: `config.continue.json`
   - Location: `%USERPROFILE%\.continue\config.json`
   - Format: JSON
   - Guide: `CONTINUE_SETUP.md`

2. **Cline (formerly Claude Dev)**
   - File: `config.cline.json`
   - Location: `%USERPROFILE%\.cline\mcp_settings.json`
   - Format: JSON
   - Guide: `CLINE_SETUP.md`

3. **Roo Coder**
   - See: `VSCODE_SETTINGS.md`
   - Configured via VS Code settings.json

4. **Aider**
   - See: `VSCODE_SETTINGS.md`
   - Configured via VS Code settings.json

## Quick Start

### Step 1: Choose Your IDE

Select the configuration file that matches your IDE or extension.

### Step 2: Find Your Username

Open PowerShell:
```powershell
echo $env:USERNAME
```

### Step 3: Copy and Configure

Copy the appropriate config file to the correct location and replace `<YOUR_USER>` with your Windows username.

#### For Codex:
```powershell
Copy-Item .\examples\config.headful.toml $env:USERPROFILE\.codex\config.toml
```

#### For Cursor:
```powershell
Copy-Item .\examples\config.cursor.toml $env:USERPROFILE\.cursor\config.toml
```

#### For Continue.dev:
```powershell
Copy-Item .\examples\config.continue.json $env:USERPROFILE\.continue\config.json
```

#### For Cline:
```powershell
Copy-Item .\examples\config.cline.json $env:USERPROFILE\.cline\mcp_settings.json
```

### Step 4: Use the Helper Script (Codex Only)

For Codex users, use the automated configuration script:
```powershell
.\scripts\Make-Config.ps1
```

Or for headless mode:
```powershell
.\scripts\Make-Config.ps1 -ConfigType headless
```

### Step 5: Start Chrome

Run the appropriate Chrome launcher script:

**Headful mode (recommended):**
```powershell
.\scripts\Start-Chrome-Debug.ps1
```

**Headless mode:**
```powershell
.\scripts\Start-ChromeMCP.ps1
```

### Step 6: Restart Your IDE

Restart your IDE or VS Code to load the new configuration.

## Configuration Differences

### Headful vs Headless

**Headful Mode:**
- Chrome window is visible
- Can manually complete CAPTCHA and Cloudflare challenges
- Recommended for sites with anti-bot protection
- Uses: `--browser-url http://localhost:9222`

**Headless Mode:**
- No visible Chrome window
- Fully automated
- Some sites may detect and block
- Uses: `--headless=new --isolated=true`

### TOML vs JSON

**TOML Format (Codex, Cursor, Windsurf):**
```toml
[mcp_servers."chrome-devtools"]
command = "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd"
args = ["--browser-url", "http://localhost:9222"]
```

**JSON Format (VS Code Extensions, Zed):**
```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd",
      "args": ["--browser-url", "http://localhost:9222"]
    }
  }
}
```

## Important Path Notes

### Windows Paths

All configuration files require proper Windows path formatting:

**In TOML files:**
- Use double backslashes: `C:\\Users\\John\\file.cmd`

**In JSON files:**
- Use double backslashes: `C:\\Users\\John\\file.cmd`
- Or use forward slashes: `C:/Users/John/file.cmd`

**In PowerShell:**
- Use single backslashes: `C:\Users\John\file.cmd`
- Or quote paths with spaces: `"C:\Program Files\Chrome\chrome.exe"`

### Finding chrome-devtools-mcp.cmd

Verify the installation path:
```powershell
Get-Command chrome-devtools-mcp
```

Common locations:
- `C:\Users\<USER>\AppData\Roaming\npm\chrome-devtools-mcp.cmd`
- `C:\Program Files\nodejs\chrome-devtools-mcp.cmd`

## Testing Your Configuration

### Verify Chrome Connection

Open in any browser:
```
http://localhost:9222/json/version
```

Expected: JSON response with Chrome version info

### Test MCP Server

Ask your AI assistant:
```
What MCP servers are available?
```

```
Open https://example.com and tell me the page title.
```

### Troubleshooting

If tests fail:

1. **Check Chrome is running:**
   ```powershell
   netstat -ano | findstr :9222
   ```

2. **Verify MCP command path:**
   ```powershell
   Test-Path "C:\Users\<YOUR_USER>\AppData\Roaming\npm\chrome-devtools-mcp.cmd"
   ```

3. **Restart everything:**
   ```powershell
   taskkill /F /IM chrome.exe
   .\scripts\Start-Chrome-Debug.ps1
   ```
   Then restart your IDE.

## Advanced Configurations

### Using npx Instead of Global Install

Replace the command path with npx:

**TOML:**
```toml
command = "npx"
args = ["chrome-devtools-mcp", "--browser-url", "http://localhost:9222"]
```

**JSON:**
```json
{
  "command": "npx",
  "args": ["chrome-devtools-mcp", "--browser-url", "http://localhost:9222"]
}
```

### Custom Chrome Port

Use a different port (e.g., 9223):

1. Update config args: `"http://localhost:9223"`
2. Start Chrome on that port:
   ```powershell
   & "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9223 --user-data-dir=C:\chrome-debug-2
   ```

### Multiple MCP Servers

Configure multiple servers in one file:

**TOML:**
```toml
[mcp_servers."chrome-devtools"]
command = "..."
args = [...]

[mcp_servers."filesystem"]
command = "..."
args = [...]
```

**JSON:**
```json
{
  "mcpServers": {
    "chrome-devtools": { ... },
    "filesystem": { ... }
  }
}
```

## IDE-Specific Notes

### Codex
- Full MCP support
- Use Make-Config.ps1 script for automatic setup
- Supports both headful and headless modes

### Cursor
- Similar to Codex
- May use different config location
- Check Cursor settings panel

### Windsurf
- Newer IDE with MCP support
- Config location may vary by version
- Refer to Windsurf documentation

### Continue.dev
- VS Code extension
- Excellent MCP integration
- See CONTINUE_SETUP.md for details

### Cline
- Formerly Claude Dev
- Strong MCP support in recent versions
- See CLINE_SETUP.md for configuration

### Zed
- Native MCP support
- Uses "context_servers" terminology
- See ZED_SETUP.md and config.zed.json

## Security Reminders

When using any configuration:

1. Never expose port 9222 to external networks
2. Only bind to localhost (127.0.0.1)
3. Use isolated Chrome profile (--user-data-dir)
4. Clear browser data after testing sessions
5. Respect website terms of service
6. Do not bypass anti-bot protections

## Getting Help

### For IDE-Specific Issues
- Check the setup guide in this directory
- Visit the IDE's documentation
- Search the IDE's GitHub issues

### For chrome-devtools-mcp Issues
- See: `docs/USAGE.md`
- Check: https://www.npmjs.com/package/chrome-devtools-mcp
- Report bugs on GitHub

### For Windows-Specific Problems
- Review PowerShell scripts in `scripts/`
- Check Windows Firewall settings
- Verify Node.js and npm installation

## Contributing

Have a configuration for another IDE? Contributions welcome:

1. Create a config file following the naming pattern
2. Add a setup guide if needed
3. Update this README
4. Test on Windows 10/11
5. Submit a pull request

## Additional Resources

- Main README: `../README.md`
- Detailed Usage: `../docs/USAGE.md`
- Test Prompts: `../tests/CODEX_TEST_PROMPTS.md`
- PowerShell Scripts: `../scripts/`
- MCP Protocol: https://modelcontextprotocol.io/
- chrome-devtools-mcp: https://www.npmjs.com/package/chrome-devtools-mcp
