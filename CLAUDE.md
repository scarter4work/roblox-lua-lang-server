# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains a Claude Code LSP plugin that integrates `luau-lsp` for Roblox Luau/Lua language intelligence. The plugin enables Claude to provide go-to-definition, find references, hover documentation, and diagnostics for `.lua` and `.luau` files.

## Plugin Structure

```
luau-lsp-plugin/
├── .claude-plugin/
│   └── plugin.json          # Plugin manifest
├── .lsp.json                 # LSP server configuration
├── README.md                 # User documentation
└── hooks/
    └── hooks.json            # Optional session hooks
```

## Key Files

- **`.lsp.json`**: The critical configuration that tells Claude Code how to start and communicate with luau-lsp. Defines command, args, file extension mappings, and initialization options.
- **`.claude-plugin/plugin.json`**: Plugin manifest with metadata (name, version, description, keywords).
- **`hooks/hooks.json`**: Optional hooks that run on session events.

## Testing the Plugin

```bash
# Local testing with plugin directory
claude --plugin-dir /path/to/luau-lsp-plugin

# Debug mode for LSP loading details
claude --debug
```

## LSP Configuration Options

The `.lsp.json` supports these key configurations:
- `command`: Executable to run (must be in PATH)
- `args`: Command-line arguments (`lsp` starts language server mode)
- `extensionToLanguage`: Maps `.lua` and `.luau` to the `luau` language ID
- `transport`: Communication method (`stdio`)
- `initializationOptions.luau-lsp.platform.type`: Set to `roblox` or `standard`
- `initializationOptions.luau-lsp.sourcemap.enabled`: Enable Rojo sourcemap support

## Prerequisites

The `luau-lsp` binary must be installed on the user's system:
- Windows: `choco install luau-lsp` or `scoop install luau-lsp`
- macOS: `brew install luau-lsp`
- Manual: Download from https://github.com/JohnnyMorganz/luau-lsp/releases

## Environment Variables

- `ENABLE_LSP_TOOL=true`: May be required to enable LSP tool functionality
