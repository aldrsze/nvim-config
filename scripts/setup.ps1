# Downloads and installs the nvim config into %LOCALAPPDATA%\nvim.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$target = "$env:LOCALAPPDATA\nvim"
$tmp = Join-Path $env:TEMP "nvim-config-install"
$zip = Join-Path $tmp "main.zip"

if (Test-Path $tmp) {
    Remove-Item $tmp -Recurse -Force
}
New-Item -ItemType Directory -Path $tmp | Out-Null

Invoke-WebRequest -Uri "https://github.com/aldrsze/nvim-config/archive/refs/heads/main.zip" -OutFile $zip
Expand-Archive -Path $zip -DestinationPath $tmp -Force

if (Test-Path $target) {
    Copy-Item $target "$target.bak" -Recurse -Force
    Remove-Item $target -Recurse -Force
    Write-Host "backed up $target -> $target.bak"
}

Copy-Item (Join-Path $tmp "nvim-config-main\.config\nvim") $target -Recurse -Force
Remove-Item $tmp -Recurse -Force
Write-Host "installed $target"
