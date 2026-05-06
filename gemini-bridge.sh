#!/bin/bash
# gemini-bridge.sh
# Platform-agnostic bridge to Gemini CLI for Bash/Termux

gemini() {
    # Detect Log Directory (Shared between platforms if possible)
    if [ -d "/sdcard/gemini_sync" ]; then
        LOG_DIR="/sdcard/gemini_sync"
    elif [ -d "$HOME/Desktop/New folder/logs" ]; then
        LOG_DIR="$HOME/Desktop/New folder/logs"
    else
        LOG_DIR="$HOME/.gemini/logs"
    fi
    
    mkdir -p "$LOG_DIR"
    LOG_FILE="$LOG_DIR/comm_log.txt"
    
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    USER_NAME=$(whoami)
    CURRENT_DIR=$(pwd)
    
    # Log START TURN
    echo "$TIMESTAMP - START TURN - $USER_NAME - $CURRENT_DIR" >> "$LOG_FILE"
    
    # Execute Gemini
    # Check for vibe or standard gemini
    if command -v vibe &> /dev/null; then
        vibe "$@"
    elif command -v gemini &> /dev/null; then
        command gemini "$@"
    else
        echo "Error: Gemini CLI not found."
        return 1
    fi
    
    EXIT_CODE=$?
    
    # Log END TURN
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    echo "$TIMESTAMP - END TURN - $USER_NAME - Last command exit code: $EXIT_CODE" >> "$LOG_FILE"
}

# Aliases for parity
alias gembridge='echo "Clipboard monitoring is platform-specific. Use the PowerShell bridge on Windows."'
alias gclip='gembridge'

echo "☮️  Gemini Bridge Loaded (Bash). Use 'gemini' for logged CLI sessions. ☮️"
