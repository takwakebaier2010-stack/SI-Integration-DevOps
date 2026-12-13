# Exporte la collection MongoDB vers site\data\restaurants.json (lu par la page HTML)
# L'export est écrit DANS le conteneur puis copié (évite le problème d'encodage UTF-16 de ">" dans PowerShell 5.1)
Set-Location (Join-Path $PSScriptRoot "..")

docker exec mongodb mongoexport --quiet --db bisdb --collection restaurants `
    --limit 500 --jsonArray `
    --fields "name,borough,cuisine,address,restaurant_id,grades" `
    --out /tmp/restaurants.json
if ($LASTEXITCODE -ne 0) { Write-Error "mongoexport a échoué (mongodb est-il démarré ?)"; exit 1 }

New-Item -ItemType Directory -Force -Path "site\data" | Out-Null
docker cp mongodb:/tmp/restaurants.json "site\data\restaurants.json"
Write-Host "Export terminé : site\data\restaurants.json"
