# Prépare l'environnement : réseau bis_network + certificat SSL auto-signé
# Usage (depuis la racine du projet) :  .\scripts\00-setup.ps1
Set-Location (Join-Path $PSScriptRoot "..")

# Docker Desktop doit être démarré
docker info 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Error "Docker Desktop n'est pas démarré."; exit 1 }

# 1. Réseau bis_network (créé seulement s'il n'existe pas)
docker network inspect bis_network 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host ">> Création du réseau bis_network"
    docker network create bis_network
} else {
    Write-Host ">> Le réseau bis_network existe déjà"
}

# 2. Certificat SSL auto-signé (généré via un conteneur openssl : pas besoin d'installer OpenSSL sur Windows)
New-Item -ItemType Directory -Force -Path "nginx\certs" | Out-Null
if (-not (Test-Path "nginx\certs\server.crt")) {
    Write-Host ">> Génération du certificat auto-signé"
    $certDir = (Resolve-Path "nginx\certs").Path
    docker run --rm -v "${certDir}:/certs" alpine/openssl req -x509 -nodes -days 365 -newkey rsa:2048 `
        -keyout /certs/server.key -out /certs/server.crt -subj "/C=TN/ST=Tunis/O=ISG/CN=localhost"
}

docker network ls --filter name=bis_network
