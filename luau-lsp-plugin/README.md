# Luau LSP Plugin for Claude Code

This plugin integrates the [luau-lsp](https://github.com/JohnnyMorganz/luau-lsp) language server into Claude Code, providing full language intelligence for Roblox Luau/Lua development.

## Features

- **IntelliSense**: Autocompletion with type information
- **Go to Definition**: Jump to symbol definitions
- **Find References**: Locate all usages of functions/variables
- **Hover Documentation**: View type signatures and docs
- **Diagnostics**: Real-time type errors and lint warnings
- **Roblox API Support**: Full Roblox type definitions preloaded

## Prerequisites

You must have `luau-lsp` installed and available in your PATH.

### Installation Options

#### Windows (Chocolatey)
```bash
choco install luau-lsp
```

#### Windows (Scoop)
```bash
scoop install luau-lsp
```

#### macOS (Homebrew)
```bash
brew install luau-lsp
```

#### From GitHub Releases
1. Download the latest release for your platform from:
   https://github.com/JohnnyMorganz/luau-lsp/releases
2. Extract the binary
3. Add the binary location to your PATH

#### Verify Installation
```bash
luau-lsp --version
```

## Plugin Installation

1. Add this plugin's marketplace to Claude Code:
   ```
   /plugin marketplace add /path/to/marketplace
   ```

2. Install the plugin:
   ```
   /plugin install luau-lsp@marketplace-name
   ```

3. Restart Claude Code

## Usage

Once installed, Claude Code will automatically start the Luau language server when you open `.lua` or `.luau` files. Claude will have access to:

- Type information for all symbols
- Roblox API documentation
- Real-time error detection
- Code navigation capabilities

## Rojo Integration

For Rojo users, the language server automatically supports sourcemaps. Run:
```bash
rojo sourcemap --watch default.project.json --output sourcemap.json
```

The server will detect and use the `sourcemap.json` file for DataModel instance resolution.

## Configuration

The plugin uses default settings optimized for Roblox development. The Roblox platform type and API definitions are loaded automatically.

### Standard Luau (Non-Roblox)

To use with standard Luau instead of Roblox, modify `.lsp.json`:

```json
{
  "luau": {
    "command": "luau-lsp",
    "args": ["lsp"],
    "extensionToLanguage": {
      ".lua": "luau",
      ".luau": "luau"
    },
    "transport": "stdio",
    "initializationOptions": {
      "luau-lsp": {
        "platform": {
          "type": "standard"
        }
      }
    },
    "settings": {},
    "maxRestarts": 3
  }
}
```

## Troubleshooting

### "Executable not found in $PATH"
Ensure `luau-lsp` is installed and in your PATH. Run `luau-lsp --version` to verify.

### Language server not starting
Check Claude Code's debug output with `claude --debug` to see LSP loading details.

### No diagnostics showing
The LSP tool may need to be enabled. Set environment variable:
```bash
export ENABLE_LSP_TOOL=true
```

## Testing the Plugin

### Local Testing
```bash
claude --plugin-dir /path/to/luau-lsp-plugin
```

## Links

- [luau-lsp GitHub](https://github.com/JohnnyMorganz/luau-lsp)
- [Luau Language](https://luau-lang.org/)
- [Roblox Developer Hub](https://create.roblox.com/docs)
