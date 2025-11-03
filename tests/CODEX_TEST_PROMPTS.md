# Codex Test Prompts for chrome-devtools-mcp

This file contains a collection of test prompts to verify your chrome-devtools-mcp setup is working correctly with Codex IDE or other AI coding assistants. Start with basic tests and progress to more complex scenarios.

## Prerequisites

Before running these tests, ensure:

1. Chrome is running with remote debugging enabled (port 9222)
2. chrome-devtools-mcp is configured in your IDE
3. Your IDE has been restarted after configuration changes

Verify Chrome debugging is active by visiting:
```
http://localhost:9222/json/version
```

## Basic Connectivity Tests

### Test 1: Check MCP Server Status

**Prompt:**
```
What is the status of the chrome-devtools MCP server? Can you connect to it?
```

**Expected Result:**
The AI should confirm that the chrome-devtools server is connected and available.

**Troubleshooting:**
If the AI reports the server is not available, check:
- Chrome is running with --remote-debugging-port=9222
- Your config.toml paths are correct
- The IDE has been restarted after config changes

---

### Test 2: List Available Browser Tools

**Prompt:**
```
What tools are available in the chrome-devtools MCP server? List the capabilities.
```

**Expected Result:**
The AI should list available browser automation capabilities such as navigation, element inspection, screenshots, etc.

---

## Basic Navigation Tests

### Test 3: Open a Simple Page

**Prompt:**
```
Open https://example.com in the browser.
```

**Expected Result:**
The AI confirms the page loaded successfully. If running in headful mode, you should see example.com appear in Chrome.

---

### Test 4: Inspect Page Title

**Prompt:**
```
Open https://example.com and tell me the page title.
```

**Expected Result:**
The AI should report "Example Domain" as the page title.

---

### Test 5: Inspect Heading Element

**Prompt:**
```
Navigate to https://example.com and tell me what the main h1 heading says.
```

**Expected Result:**
The AI should report "Example Domain" as the h1 text content.

---

### Test 6: Count Links on Example Page

**Prompt:**
```
Go to https://example.com and count how many anchor links are on the page.
```

**Expected Result:**
The AI should report 1 link (the "More information..." link).

---

## Intermediate Tests

### Test 7: Inspect Multiple Elements

**Prompt:**
```
Open https://example.com and inspect the following:
1. The main heading text
2. The paragraph text
3. The number of links on the page
```

**Expected Result:**
The AI provides detailed information about all requested elements.

---

### Test 8: Navigate and Inspect Google

**Prompt:**
```
Navigate to https://www.google.com and tell me:
1. What is the page title?
2. How many links are in the navigation?
3. Is there a search input field?
```

**Expected Result:**
The AI provides information about Google's homepage structure. Note that Google may show regional variations.

**Note:** Google may present anti-bot challenges. If using headful mode, manually complete any verification.

---

### Test 9: Check Page Load Status

**Prompt:**
```
Open https://example.com and verify the page has fully loaded. Report the load state.
```

**Expected Result:**
The AI confirms the page load state (should be "complete" or "loaded").

---

## Screenshot Tests

### Test 10: Take Basic Screenshot

**Prompt:**
```
Navigate to https://example.com and take a screenshot of the page.
```

**Expected Result:**
The AI confirms a screenshot was taken and may provide the image or path to the saved file.

---

### Test 11: Screenshot of OpenAI Homepage

**Prompt:**
```
Open https://www.openai.com and take a screenshot of the homepage.
```

**Expected Result:**
Screenshot is captured. If you encounter Cloudflare verification:
- In headful mode: Manually complete the challenge, then retry
- In headless mode: Switch to headful mode for sites with protection

**Cloudflare Behavior:**
This site may trigger Cloudflare's "Checking your browser" challenge. This is expected behavior. Do not attempt to bypass it. Use headful mode and complete verification manually.

---

## DOM Inspection Tests

### Test 12: Find Specific Element by ID

**Prompt:**
```
Go to https://example.com and check if there is an element with id "content". If so, describe it.
```

**Expected Result:**
The AI should identify and describe the content div element.

---

### Test 13: Query All Paragraphs

**Prompt:**
```
Navigate to https://example.com and count all paragraph elements on the page. Tell me the text of the first paragraph.
```

**Expected Result:**
Reports the number of paragraph elements and the text content of the first one.

---

### Test 14: Check for Forms

**Prompt:**
```
Open https://www.google.com and check if there is a search form. What is the input field's name attribute?
```

**Expected Result:**
Identifies the Google search form and reports the input field attributes.

---

## Advanced Tests

### Test 15: Multi-Step Navigation

**Prompt:**
```
Perform the following steps:
1. Open https://example.com
2. Verify the page title contains "Example"
3. Take a screenshot
4. Report the number of links on the page
```

**Expected Result:**
The AI completes all steps in sequence and reports results for each.

---

### Test 16: Performance Trace

**Prompt:**
```
Navigate to https://example.com and capture a performance trace. Report the page load time if available.
```

**Expected Result:**
The AI provides performance metrics such as load time, DOM ready time, etc.

**Note:** This test requires chrome-devtools-mcp to support performance tracing APIs.

---

### Test 17: Check Network Activity

**Prompt:**
```
Open https://example.com and monitor network requests. How many HTTP requests were made to load the page?
```

**Expected Result:**
Reports the number of network requests made during page load.

**Note:** Requires network monitoring capabilities in chrome-devtools-mcp.

---

### Test 18: JavaScript Execution

**Prompt:**
```
Navigate to https://example.com and execute JavaScript to get the document.body.innerHTML. Tell me the length of the HTML content.
```

**Expected Result:**
Executes JavaScript in the page context and reports the HTML content length.

---

## Error Handling Tests

### Test 19: Invalid URL

**Prompt:**
```
Try to open https://this-domain-definitely-does-not-exist-12345.com and tell me what happens.
```

**Expected Result:**
The AI reports a connection error or DNS failure gracefully.

---

### Test 20: Timeout Scenario

**Prompt:**
```
Navigate to a very slow-loading page and report if there are any timeout issues.
```

**Expected Result:**
The AI handles timeouts gracefully and reports the issue.

---

## Cloudflare and Anti-Bot Tests

### Test 21: Cloudflare Protected Site (Headful)

**Prompt:**
```
Open https://www.cloudflare.com in headful mode and take a screenshot after the page loads.
```

**Expected Result:**
- In headful mode: You may need to manually complete verification, then the screenshot succeeds
- In headless mode: May be blocked by Cloudflare

**Important:** Do not attempt to bypass Cloudflare protection. Use headful mode and complete challenges manually.

---

### Test 22: Site with reCAPTCHA

**Prompt:**
```
Navigate to a site with reCAPTCHA and report what you see.
```

**Expected Result:**
The AI detects the reCAPTCHA challenge. In headful mode, you can manually complete it.

---

## Cleanup and Reset Tests

### Test 23: Close All Tabs

**Prompt:**
```
Close all open tabs in the browser except the first one.
```

**Expected Result:**
All tabs except one are closed (if supported by chrome-devtools-mcp).

---

### Test 24: Clear Browser Data

**Prompt:**
```
Clear browser cookies and cache for the current session.
```

**Expected Result:**
Browser data is cleared (if supported).

---

## Troubleshooting Failed Tests

If tests fail, check the following:

### Connection Issues
```powershell
# Verify Chrome is running
Get-Process chrome -ErrorAction SilentlyContinue

# Check port 9222 is listening
netstat -ano | findstr :9222

# Test debugging endpoint
Invoke-WebRequest -Uri "http://localhost:9222/json/version"
```

### Configuration Issues
```powershell
# Verify config file exists
Test-Path $env:USERPROFILE\.codex\config.toml

# Display current config
Get-Content $env:USERPROFILE\.codex\config.toml

# Verify chrome-devtools-mcp.cmd location
Get-Command chrome-devtools-mcp
```

### Restart Everything
```powershell
# Kill Chrome and Node processes
taskkill /F /IM chrome.exe
taskkill /F /IM node.exe

# Restart using the provided script
.\scripts\Start-Chrome-Debug.ps1
```

Then restart your IDE (Codex, Cursor, Windsurf, etc.).

---

## Test Results Template

Use this template to document your test results:

```
Test Date: _______________
Windows Version: _______________
Chrome Version: _______________
Node.js Version: _______________
IDE: Codex / Cursor / Windsurf / Other: _______________
Config Mode: Headful / Headless

Test Results:
[ ] Test 1: MCP Server Status - Pass / Fail
[ ] Test 2: List Capabilities - Pass / Fail
[ ] Test 3: Open Simple Page - Pass / Fail
[ ] Test 4: Inspect Page Title - Pass / Fail
[ ] Test 5: Inspect Heading - Pass / Fail
[ ] Test 6: Count Links - Pass / Fail
[ ] Test 7: Multiple Elements - Pass / Fail
[ ] Test 8: Google Navigation - Pass / Fail
[ ] Test 9: Page Load Status - Pass / Fail
[ ] Test 10: Basic Screenshot - Pass / Fail
[ ] Test 11: OpenAI Screenshot - Pass / Fail / Cloudflare
[ ] Test 12: Find Element by ID - Pass / Fail
[ ] Test 13: Query Paragraphs - Pass / Fail
[ ] Test 14: Check Forms - Pass / Fail
[ ] Test 15: Multi-Step Navigation - Pass / Fail

Notes:
_______________________________________________________________
_______________________________________________________________
_______________________________________________________________
```

---

## Additional Test Ideas

Feel free to create your own tests:

- Test form submission and input interaction
- Verify cookie handling
- Test JavaScript-heavy single-page applications
- Check accessibility features
- Validate viewport resizing
- Test file downloads
- Monitor console errors and warnings
- Test different authentication flows (on sites you own)

---

## Ethical Testing Guidelines

When creating and running tests:

1. Only test on sites you own or have permission to access
2. Respect robots.txt and site terms of service
3. Do not attempt to bypass security measures
4. Use headful mode for sites with anti-bot protection
5. Complete verification challenges manually
6. Do not use for unauthorized data collection
7. Be mindful of server load and rate limits

---

## Reporting Issues

If you find issues with chrome-devtools-mcp on Windows:

1. Document which test failed
2. Capture error messages or logs
3. Note your Windows, Chrome, and Node.js versions
4. Include your config.toml (with sensitive info redacted)
5. Report via GitHub issues with detailed information

---

## Contributing Test Prompts

Have a useful test prompt? Contribute by:

1. Adding it to this file
2. Documenting expected results
3. Noting any special requirements
4. Submitting a pull request

Your contributions help improve Windows support for the entire community.
