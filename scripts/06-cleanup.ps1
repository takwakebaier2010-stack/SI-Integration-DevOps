# Nettoyage. Par défaut les volumes sont conservés ; -Volumes les supprime aussi.
# Usage :  .\scripts\06-cleanup.ps1          ou          .\scripts\06-cleanup.ps1 -Volumes
param([switch]$Volumes)
Set-Location (Join-Path $PSScriptRoot "..")

docker rm -f nginx-deploy 2>$null | Out-Null      # conteneur créé par Jenkins
if ($Volumes) { docker compose down -v } else { docker compose down }
Write-Host "Nettoyage terminé (le réseau bis_network est conservé : docker network rm bis_network pour le supprimer)."
