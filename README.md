# Chrome DevTools MCP — Windows Setup for Codex

A comprehensive guide for setting up chrome-devtools-mcp on Windows, specifically configured for Codex IDE and other AI coding assistants. This repository provides scripts, configuration examples, and detailed instructions to get Chrome browser automation working reliably on Windows environments.

## What is chrome-devtools-mcp?

chrome-devtools-mcp is a Model Context Protocol (MCP) server that enables AI coding assistants to control Chrome browser instances. It allows your AI assistant to navigate websites, inspect DOM elements, take screenshots, and interact with web pages programmatically.

## Prerequisites

Before you begin, ensure you have the following installed on your Windows system:

- Node.js (version 16 or higher) - Download from https://nodejs.org/
- npm (comes with Node.js)
- Google Chrome browser
- Codex IDE, Cursor, Windsurf, or any other MCP-compatible coding assistant
- PowerShell 5.1 or higher (included with Windows 10/11)

## Installation

### Prerequisites

Before you begin, ensure you have:

- **Node.js v20.19 or newer** (latest maintenance LTS) - Download from https://nodejs.org/
- **Google Chrome** (latest stable version) - Download from https://www.google.com/chrome/
- **npm** (comes with Node.js)

Verify your installation:

```powershell
node --version
npm --version
```

### Recommended Method: Using npx (Official)

The official and recommended way is to use `npx` which requires NO global installation:

```powershell
npx -y chrome-devtools-mcp@latest --help
```

This ensures you always use the latest version. Your IDE configuration will use:

```toml
command = "npx"
args = ["-y", "chrome-devtools-mcp@latest"]
```

### Alternative Method: Global Installation

If you prefer a global installation (faster startup, works offline):

```powershell
npm install -g chrome-devtools-mcp
```

Verify the installation:

```powershell
chrome-devtools-mcp --version
```

Your IDE configuration will use:

```toml
command = "C:\\Users\\<YOUR_USER>\\AppData\\Roaming\\npm\\chrome-devtools-mcp.cmd"
args = ["--browser-url=http://localhost:9222"]
```

### Step 2: Test Chrome Connection

Start Chrome with remote debugging enabled:

```powershell
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --remote-debugging-port=9222 --user-data-dir="%TEMP%\chrome-profile-stable"
```

**Important:** Chrome requires a non-default user data directory when remote debugging is enabled for security reasons.

Verify Chrome is accepting connections:

```powershell
Invoke-WebRequest -Uri "http://localhost:9222/json/version"
```

You should see a JSON response with browser version information.

## Quick Start

### Using the Automated Scripts

This repository includes PowerShell scripts to simplify the setup process:

1. **Headful mode** (recommended for sites with anti-bot protection):
   ```powershell
   .\scripts\Start-Chrome-Debug.ps1
   ```

2. **Headless mode** (for automation without UI):
   ```powershell
   .\scripts\Start-ChromeMCP.ps1
   ```

3. **Configure Codex automatically**:
   ```powershell
   .\scripts\Make-Config.ps1
   ```

### Manual Configuration

#### For Codex IDE (Official Method)

**Option 1: Using Codex CLI (Recommended)**

```powershell
codex mcp add chrome-devtools -- npx chrome-devtools-mcp@latest
```

**Option 2: Manual Configuration**

Copy one of the example configuration files to your Codex config directory:

```powershell
Copy-Item .\examples\config.headful.toml $env:USERPROFILE\.codex\config.toml
```

**Windows 11 Specific Configuration (Official Recommendation):**

On Windows 11, use the `cmd` wrapper and increase the startup timeout. Your `.codex/config.toml` should look like:

```toml
[mcp_servers.chrome-devtools]
command = "cmd"
args = [
    "/c",
    "npx",
    "-y",
    "chrome-devtools-mcp@latest",
]
env = { SystemRoot="C:\\Windows", PROGRAMFILES="C:\\Program Files" }
startup_timeout_ms = 20000
```

For connecting to a manually started Chrome instance, add `--browser-url=http://localhost:9222` to the args.

#### For Other IDEs

See the `examples/` directory for IDE-specific configuration files and setup guides.

## Usage Examples

Once configured, you can ask your AI assistant to perform browser automation tasks:

**Example 1: Open a URL and inspect elements**
```
Open https://example.com and tell me what the main heading says
```

**Example 2: Count links on a page**
```
Navigate to https://news.ycombinator.com and count how many links are on the page
```

**Example 3: Take a screenshot**
```
Open https://github.com and take a screenshot of the homepage
```

**Example 4: Inspect specific elements**
```
Go to https://www.wikipedia.org and inspect the search input field
```

## Important Notes

### Cloudflare and Anti-Bot Protection

Many modern websites use Cloudflare or similar anti-bot protection mechanisms. When you encounter these:

- **Use headful mode** (scripts/Start-Chrome-Debug.ps1) to manually complete challenges
- **Do not attempt to bypass** automated protection systems
- **Wait for verification** to complete before issuing AI commands
- Some sites may not work in headless mode due to detection mechanisms

### Ethical Use

This tool is intended for:
- Testing your own web applications
- Legitimate web scraping with permission
- Automation of repetitive tasks on sites you own or have authorization to access

Do not use this tool to:
- Bypass security measures or terms of service
- Perform unauthorized data collection
- Engage in any malicious or illegal activities

## Troubleshooting

### Quick Checks

1. **Test npx works:**
   ```powershell
   npx -y chrome-devtools-mcp@latest --help
   ```

2. **Check Chrome debugging port:**
   ```powershell
   Invoke-WebRequest -Uri "http://localhost:9222/json/version"
   ```

3. **Verify Node.js version (must be 20.19+):**
   ```powershell
   node --version
   ```

### Common Issues

#### Chrome won't start on port 9222

Check if another process is using the port:

```powershell
netstat -ano | findstr :9222
```

Kill existing Chrome processes:

```powershell
taskkill /F /IM chrome.exe
```

#### MCP server fails to connect

1. Verify Chrome is running with remote debugging enabled
2. Check that http://localhost:9222/json/version returns data
3. Review the startup_timeout_ms setting in your config.toml
4. Check Windows Firewall is not blocking local connections

#### Error: `[ERR_MODULE_NOT_FOUND]`

Clear npm cache:

```powershell
npm cache clean --force
Remove-Item -Recurse -Force $env:LOCALAPPDATA\npm-cache\_npx -ErrorAction SilentlyContinue
```

#### Path issues in config files

Ensure all paths use proper format:
- **TOML files:** Use double backslashes: `C:\\Users\\...`
- **JSON files:** Use double backslashes: `C:\\Users\\...`

For complete troubleshooting, see [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)

## Compatible IDEs and Coding Assistants

This setup works with any MCP-compatible AI coding assistant on Windows:

- **Codex IDE** - Full MCP support with config.toml
  - Install via CLI: `codex mcp add chrome-devtools -- npx chrome-devtools-mcp@latest`
  - [Official MCP Guide](https://github.com/openai/codex/blob/main/docs/advanced.md#model-context-protocol-mcp)
  - Windows 11: Use cmd wrapper with 20 second timeout (see config examples)
  
- **Cursor** - Configure via MCP settings
  - One-click install available from official repository
  - Manual configuration in Settings > MCP
  
- **Windsurf** - Supports MCP servers
  - [Official MCP Guide](https://docs.windsurf.com/windsurf/cascade/mcp#mcp-config-json)
  
- **Continue.dev** - MCP integration for VS Code
  - Install MCP servers via extension settings
  
- **Cline** - VS Code extension (formerly Claude Dev)
  - [Official MCP Guide](https://docs.cline.bot/mcp/configuring-mcp-servers)
  
- **Zed Editor** - Native MCP protocol support
  - Uses "context_servers" configuration
  
- **Visual Studio** - Built-in MCP support
  - One-click install available
  
- **Copilot / VS Code** - GitHub Copilot with MCP
  - Install via VS Code CLI: `code --add-mcp '{"name":"chrome-devtools","command":"npx","args":["chrome-devtools-mcp@latest"]}'`
  
- **JetBrains AI Assistant & Junie** - MCP support in IntelliJ IDEA and other JetBrains IDEs
  
- Other editors with MCP client implementations

**All configurations use the official recommended method:**
```json
{
  "mcpServers": {
    "chrome-devtools": {
      "command": "npx",
      "args": ["-y", "chrome-devtools-mcp@latest"]
    }
  }
}
```

Configuration may vary slightly by editor. Refer to `docs/USAGE.md` and `examples/` for detailed setup instructions for each platform.

## Documentation

- [Detailed Usage Guide](docs/USAGE.md) - Complete setup and configuration
- [Troubleshooting Guide](docs/TROUBLESHOOTING.md) - Solutions to common problems
- [Example Configurations](examples/) - Ready-to-use config files for all IDEs
- [PowerShell Scripts](scripts/) - Automation helpers
- [Test Prompts](tests/CODEX_TEST_PROMPTS.md) - Sample commands to verify setup

### Official chrome-devtools-mcp Resources

- [Official GitHub Repository](https://github.com/ChromeDevTools/chrome-devtools-mcp)
- [npm Package](https://www.npmjs.com/package/chrome-devtools-mcp)
- [Tool Reference](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/main/docs/tool-reference.md)
- [Official Troubleshooting](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/main/docs/troubleshooting.md)
- [Contributing Guide](https://github.com/ChromeDevTools/chrome-devtools-mcp/blob/main/CONTRIBUTING.md)

## Contributing

Contributions are welcome. If you encounter issues or have improvements:

1. Fork the repository
2. Create a feature branch
3. Submit a pull request with a clear description of changes

Please ensure all scripts and configurations are tested on Windows 10/11 before submitting.

## Issues

If you encounter problems:

1. Check the troubleshooting section in `docs/USAGE.md`
2. Search existing issues on GitHub
3. Create a new issue with detailed information:
   - Windows version
   - Node.js version
   - Chrome version
   - Error messages or logs

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Acknowledgments

Built for the chrome-devtools-mcp package by the MCP community. Special thanks to all contributors working to make browser automation accessible on Windows platforms.
