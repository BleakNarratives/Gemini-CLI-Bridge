# C:\Users\Thumper\Desktop\New folder\gemini-bridge.ps1
# Bridge to Gemini CLI for PowerShell v2.0

function gemini {
    <#
    .SYNOPSIS
        Wrapper for the Gemini CLI with session logging.
    #>
    param(
        [Parameter(ValueFromRemainingArguments=$true)]
        $ArgsList
    )

    # Detect Log Directory (Shared between platforms if possible)
    $logDir = "C:\Users\Thumper\Desktop\New folder\logs"
    if (Test-Path "/sdcard/gemini_sync") { $logDir = "/sdcard/gemini_sync" }
    
    $logFile = "$logDir\comm_log.txt"

    # Ensure log directory exists
    if (-not (Test-Path $logDir)) {
        New-Item -ItemType Directory -Path $logDir -Force | Out-Null
    }

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $user = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
    $currentDir = Get-Location

    # Log START TURN
    $startMsg = "$timestamp - START TURN - $user - $currentDir"
    Add-Content -Path $logFile -Value $startMsg

    # Execute Gemini or Vibe
    if (Get-Command vibe -ErrorAction SilentlyContinue) {
        & vibe @ArgsList
    } elseif (Get-Command gemini -ErrorAction SilentlyContinue) {
        & gemini @ArgsList
    } else {
        Write-Error "Gemini or Vibe CLI not found."
        return
    }

    $exitCode = $LASTEXITCODE

    # Log END TURN
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $endMsg = "$timestamp - END TURN - $user - Last command exit code: $exitCode"
    Add-Content -Path $logFile -Value $endMsg
}

function Watch-GeminiClipboard {
    param([int]$Interval = 3)
    Write-Host ">> Monitoring clipboard for Gemini context. Press Ctrl+C to stop." -ForegroundColor Cyan
    $lastContent = Get-Clipboard -Raw
    while ($true) {
        $currentContent = Get-Clipboard -Raw
        if ($currentContent -and $currentContent -ne $lastContent) {
            Write-Host "[$(Get-Date -Format 'HH:mm:ss')] New clipboard data detected." -ForegroundColor Green
            $lastContent = $currentContent
        }
        Start-Sleep -Seconds $Interval
    }
}

function gemconnect {
    <#
    .SYNOPSIS
        Quick launch an SSH connection to other bridge devices.
    #>
    param([string]$Target)
    if (-not $Target) {
        Write-Host "Usage: gemconnect <user@ip-or-hostname>" -ForegroundColor Cyan
        return
    }
    Write-Host ">> Establishing secure bridge to $Target..." -ForegroundColor Green
    ssh $Target
}

# Aliases
Set-Alias -Name gembridge -Value Watch-GeminiClipboard
Set-Alias -Name gclip -Value Watch-GeminiClipboard
Set-Alias -Name gcon -Value gemconnect

Write-Host "☮️  Gemini Bridge v2 Loaded. Functions: gemini, gembridge, gemconnect (gcon). ☮️" -ForegroundColor Yellow
