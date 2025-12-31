# Claude Code Task: Create a Luau LSP Plugin for Roblox Lua Development

## Objective

Create a Claude Code LSP plugin that provides language intelligence for Roblox Luau/Lua files. This plugin will integrate the `luau-lsp` language server into Claude Code, giving Claude real-time code intelligence including go-to-definition, find references, hover documentation, and diagnostics for `.lua` and `.luau` files.

---

## Background Information

### What is an LSP Plugin?

Claude Code supports Language Server Protocol (LSP) plugins that provide real-time code intelligence. LSP plugins give Claude:
- **goToDefinition** - Jump to where symbols are defined
- **findReferences** - Find all usages of a function/variable
- **hover** - Display type information and documentation
- **documentSymbol** - View file structure
- **getDiagnostics** - Real-time error and warning detection

### The Language Server: luau-lsp

The `luau-lsp` project (https://github.com/JohnnyMorganz/luau-lsp) is a fully-featured Language Server Protocol implementation for Luau, the programming language used by Roblox. It provides:
- Full Roblox API type definitions and documentation (preloaded by default)
- Rojo sourcemap support for DataModel instance trees
- Type checking, linting, autocompletion, and all standard LSP features
- Support for `.lua` and `.luau` file extensions

---

## Plugin Structure to Create

Create the following directory structure:

```
luau-lsp-plugin/
├── .claude-plugin/
│   └── plugin.json          # Plugin manifest (required)
├── .lsp.json                 # LSP server configuration (required)
├── README.md                 # Documentation
└── hooks/                    # Optional: hooks for additional functionality
    └── hooks.json
```

---

## File Contents

### 1. `.claude-plugin/plugin.json`

```json
{
  "name": "luau-lsp",
  "description": "Roblox Luau/Lua language server integration for Claude Code. Provides IntelliSense, type checking, go-to-definition, find references, hover documentation, and diagnostics for Roblox game development.",
  "version": "1.0.0",
  "author": {
    "name": "Your Name"
  },
  "homepage": "https://github.com/JohnnyMorganz/luau-lsp",
  "license": "MIT",
  "keywords": ["roblox", "luau", "lua", "lsp", "language-server", "game-development"]
}
```

### 2. `.lsp.json`

This is the critical configuration file that tells Claude Code how to start and communicate with the language server.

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
    "initializationOptions": {},
    "settings": {},
    "maxRestarts": 3
  }
}
```

#### Configuration Options Explained:

| Field | Description |
|-------|-------------|
| `command` | The executable to run (`luau-lsp` must be in PATH) |
| `args` | Command-line arguments (`lsp` starts the language server mode) |
| `extensionToLanguage` | Maps file extensions to the language ID |
| `transport` | Communication method (`stdio` for stdin/stdout) |
| `initializationOptions` | Options sent during LSP initialization |
| `settings` | Runtime settings for the language server |
| `maxRestarts` | How many times to restart if the server crashes |

### 3. `README.md`

```markdown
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

## Links

- [luau-lsp GitHub](https://github.com/JohnnyMorganz/luau-lsp)
- [Luau Language](https://luau-lang.org/)
- [Roblox Developer Hub](https://create.roblox.com/docs)
- [Claude Code LSP Documentation](https://code.claude.com/docs/en/plugins-reference)
```

### 4. `hooks/hooks.json` (Optional)

This optional file can add hooks for enhanced functionality, such as automatically generating Rojo sourcemaps:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": ".*",
        "hooks": [
          {
            "type": "command",
            "command": "echo 'Luau LSP plugin loaded. Ensure luau-lsp is in PATH.'"
          }
        ]
      }
    ]
  }
}
```

---

## Advanced Configuration Options

### For Enhanced Roblox Support

If you want to explicitly pass Roblox type definitions, modify `.lsp.json`:

```json
{
  "luau": {
    "command": "luau-lsp",
    "args": [
      "lsp",
      "--definition:@roblox=globalTypes.d.luau"
    ],
    "extensionToLanguage": {
      ".lua": "luau",
      ".luau": "luau"
    },
    "transport": "stdio",
    "initializationOptions": {
      "luau-lsp": {
        "platform": {
          "type": "roblox"
        },
        "sourcemap": {
          "enabled": true,
          "autogenerate": false
        }
      }
    },
    "settings": {},
    "maxRestarts": 3
  }
}
```

### For Standard Luau (Non-Roblox)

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

### With Debug Logging

For troubleshooting, you can enable verbose logging:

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
    "loggingConfig": {
      "args": ["--verbose"],
      "env": {}
    },
    "maxRestarts": 3
  }
}
```

---

## Testing the Plugin

### Method 1: Local Testing with --plugin-dir

```bash
claude --plugin-dir /path/to/luau-lsp-plugin
```

### Method 2: Create a Test Marketplace

1. Create a marketplace directory:
```
test-marketplace/
├── .claude-plugin/
│   └── marketplace.json
└── luau-lsp-plugin/
    ├── .claude-plugin/
    │   └── plugin.json
    ├── .lsp.json
    └── README.md
```

2. Create `test-marketplace/.claude-plugin/marketplace.json`:
```json
{
  "name": "test-marketplace",
  "owner": {
    "name": "Developer"
  },
  "plugins": [
    {
      "name": "luau-lsp",
      "source": "./luau-lsp-plugin",
      "description": "Roblox Luau language server for Claude Code"
    }
  ]
}
```

3. Add and install:
```
/plugin marketplace add /path/to/test-marketplace
/plugin install luau-lsp@test-marketplace
```

### Verification Steps

1. After installation, restart Claude Code
2. Open a `.lua` or `.luau` file
3. Ask Claude to use LSP features:
   - "Find the definition of this function"
   - "What references this variable?"
   - "What type is this?"
   - "Are there any errors in this file?"

---

## Troubleshooting Checklist

1. **Binary installed?** Run `luau-lsp --version`
2. **In PATH?** Run `which luau-lsp` (Unix) or `where luau-lsp` (Windows)
3. **Plugin structure correct?** Verify `.claude-plugin/plugin.json` is NOT inside any other folder
4. **LSP tool enabled?** May need `ENABLE_LSP_TOOL=true` environment variable
5. **Debug output?** Run `claude --debug` to see LSP loading logs
6. **File extensions?** Ensure your files are `.lua` or `.luau`

---

## Summary of Required Actions

1. **Create the plugin directory structure** as specified above
2. **Create all required files**: `plugin.json`, `.lsp.json`, `README.md`
3. **Ensure luau-lsp is installed** and in PATH on the user's system
4. **Test the plugin** using `--plugin-dir` flag
5. **Optionally create a marketplace** for distribution

The plugin is minimal by design - the `.lsp.json` file does the heavy lifting by telling Claude Code how to launch and communicate with the luau-lsp language server.
