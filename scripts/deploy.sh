#!/bin/bash
# Appelé par Jenkins. Déploie sur le conteneur nginx-deploy UNIQUEMENT les fichiers
# de site/ modifiés par le dernier commit (tout au 1er déploiement ou si FULL_DEPLOY=true).
set -e
NAME=nginx-deploy
NET=bis_network
PORT=8082
DEST=/usr/share/nginx/html

# 1. Création du nouveau conteneur Nginx s'il n'existe pas
if ! docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  echo ">> Création du conteneur $NAME"
  docker run -d --name "$NAME" --network "$NET" -p "$PORT":80 --restart unless-stopped nginx:1.27-alpine
  FULL_DEPLOY=true
fi
docker start "$NAME" >/dev/null 2>&1 || true

# 2. Liste des fichiers modifiés
if [ "$FULL_DEPLOY" = "true" ] || ! git rev-parse HEAD~1 >/dev/null 2>&1; then
  echo ">> Déploiement complet"
  CHANGES=$(git ls-files site | sed 's/^/M\t/')
else
  CHANGES=$(git diff --name-status HEAD~1 HEAD -- site)
fi

if [ -z "$CHANGES" ]; then echo ">> Aucun fichier modifié dans site/"; exit 0; fi

# 3. Copie / suppression
echo "$CHANGES" | while IFS=$'\t' read -r status file; do
  rel="${file#site/}"
  case "$status" in
    D*) echo "  - suppression $rel"; docker exec "$NAME" rm -f "$DEST/$rel" ;;
    *)  echo "  + copie $rel"
        docker exec "$NAME" mkdir -p "$DEST/$(dirname "$rel")"
        docker cp "$file" "$NAME:$DEST/$rel" ;;
  esac
done

# 4. Vérification depuis Jenkins (via le réseau Docker)
sleep 1
curl -fsS -o /dev/null -w "HTTP %{http_code} sur http://$NAME/\n" "http://$NAME/"
