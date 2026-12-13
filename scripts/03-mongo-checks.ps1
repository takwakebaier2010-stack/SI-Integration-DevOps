# Commandes pour les captures d'écran MongoDB (le script JS est copié dans le conteneur : pas de souci de guillemets PowerShell)
Set-Location (Join-Path $PSScriptRoot "..")

docker cp mongo\checks.js mongodb:/tmp/checks.js
docker exec mongodb mongosh --quiet bisdb /tmp/checks.js
