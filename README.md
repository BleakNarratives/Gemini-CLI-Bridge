# Gemini Bridge Toolkit

A platform-agnostic bridge for the Gemini and Vibe CLIs, providing unified logging and environment parity across Windows (PowerShell/VS Code) and Android (Termux/Bash).

## Features

- **Platform Agnostic**: Specialized scripts for both PowerShell (`.ps1`) and Bash (`.sh`).
- **Unified Logging**: Maintains a single communication log (`comm_log.txt`) with consistent `START TURN` and `END TURN` markers.
- **Smart CLI Selection**: Automatically detects and prioritizes the `vibe` CLI, falling back to `gemini` if needed.
- **Clipboard Sync (Windows)**: Includes `Watch-GeminiClipboard` (aliased as `gembridge`) for monitoring context.

## Installation

### PowerShell (Windows/VS Code)
1. Add the following line to your `$PROFILE`:
   ```powershell
   . "$HOME\gemini-bridge.ps1"
   ```
2. Copy `gemini-bridge.ps1` to your `$HOME` directory.

### Bash (Termux/Git Bash)
1. Add the following line to your `~/.bashrc`:
   ```bash
   source ~/gemini-bridge.sh
   ```
2. Copy `gemini-bridge.sh` to your `~/` directory.

## Usage

- `gemini [args]`: Runs the Gemini (or Vibe) CLI with automated logging.
- `gembridge`: (PowerShell only) Starts the clipboard monitor.
- `gclip`: Alias for `gembridge`.

## Logging
Logs are saved to the first available directory:
1. `/sdcard/gemini_sync/`
2. `C:\Users\Thumper\Desktop\New folder\logs\`
3. `~/.gemini/logs/`
