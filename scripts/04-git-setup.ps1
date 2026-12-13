# Initialisation du dépôt Git (remplacer par l'URL de VOTRE dépôt PRIVÉ vide)
# Usage :  .\scripts\04-git-setup.ps1 https://github.com/USER/REPO.git
param(
    [Parameter(Mandatory = $true)][string]$RepoUrl
)
Set-Location (Join-Path $PSScriptRoot "..")

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Write-Error "Git n'est pas installé (https://git-scm.com/download/win)"; exit 1 }

git init -b main
git add .
git commit -m "Initial commit"
git remote add origin $RepoUrl
git push -u origin main
git checkout -b develop
git push -u origin develop

Write-Host "Travaillez sur develop ; en fin de projet : git checkout main ; git merge develop ; git push"
