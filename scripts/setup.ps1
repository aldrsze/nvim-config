# Copies the neovim config into place.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$scripts = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $scripts

# Neovim on Windows reads its config from %LOCALAPPDATA%\nvim, not ~/.config.
$target = "$env:LOCALAPPDATA\nvim"

if (Test-Path $target) {
    Copy-Item $target "$target.bak" -Recurse -Force
    Write-Host "backed up $target -> $target.bak"
}

Copy-Item "$repo\.config\nvim" $target -Recurse -Force
Write-Host "installed $target"
Read-Host "Press Enter to close"
