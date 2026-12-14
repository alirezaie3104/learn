# Clone (or update) the learn repository on Windows and configure Git.
# Usage (PowerShell):  .\setup.ps1      (set $env:LEARN_DIR to choose another folder)
$Target = if ($env:LEARN_DIR) { $env:LEARN_DIR } else { "$HOME\learn" }
$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/alirezaie3104/learn.git"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git is not installed. Download it from https://git-scm.com/download/win"
}

if (Test-Path "$Target\.git") {
    Write-Host "Updating $Target ..."
    git -C $Target pull --ff-only
} else {
    Write-Host "Cloning into $Target ..."
    git clone $RepoUrl $Target
}

if (-not (git config --global user.name)) {
    git config --global user.name (Read-Host "Git user.name")
}
if (-not (git config --global user.email)) {
    git config --global user.email (Read-Host "Git user.email (GitHub no-reply recommended)")
}

git -C $Target config pull.rebase false
Write-Host "Done. Repository is at: $Target"
