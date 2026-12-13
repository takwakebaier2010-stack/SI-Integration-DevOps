# Build de l'image Jenkins, démarrage de mongodb / jenkins / nginx1 / nginx2
# Usage :  .\scripts\01-start.ps1
Set-Location (Join-Path $PSScriptRoot "..")

docker compose build
docker compose up -d
docker compose ps

Write-Host "`nMot de passe initial Jenkins (attente du démarrage, max ~2 min) :"
$pwd1 = $null
for ($i = 0; $i -lt 24; $i++) {
    $pwd1 = docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword 2>$null
    if ($LASTEXITCODE -eq 0 -and $pwd1) { break }
    Start-Sleep -Seconds 5
}
if ($pwd1) { Write-Host $pwd1 -ForegroundColor Yellow } else { Write-Warning "Pas encore prêt : relancer 'docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword'" }
Write-Host "`nJenkins : http://localhost:8080"
