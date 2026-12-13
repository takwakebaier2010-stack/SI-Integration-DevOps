# Regroupe toutes les commandes de vérification pour les captures du rapport (C1 à C6, C12)
Set-Location (Join-Path $PSScriptRoot "..")

Write-Host "=== C1 : réseau bis_network ===" -ForegroundColor Cyan
docker network inspect bis_network --format '{{range .Containers}}{{.Name}}  {{.IPv4Address}}{{end}}'
Write-Host "`n=== C2 : conteneurs et ports ===" -ForegroundColor Cyan
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Ports}}\t{{.Status}}"

Write-Host "`n=== C3 : volumes ===" -ForegroundColor Cyan
docker volume ls --filter name=bis_

Write-Host "`n=== C5/C6 : réponses Nginx (curl.exe, pas l'alias curl de PowerShell) ===" -ForegroundColor Cyan
foreach ($u in @("http://localhost", "https://localhost", "http://localhost:8081", "https://localhost:8443", "http://localhost:8082")) {
    Write-Host "--- $u"
    curl.exe -sk -I --max-time 5 $u | Select-String -Pattern "HTTP/|X-Served-By"
}
