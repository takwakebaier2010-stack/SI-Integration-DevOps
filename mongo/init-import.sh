#!/bin/bash
# Exécuté automatiquement au 1er démarrage (volume vide) par l'image mongo
echo ">> Import de la collection restaurants"
mongoimport --db bisdb --collection restaurants --file /seed/restaurants.json
echo ">> Documents importés :"
mongosh --quiet bisdb --eval 'db.restaurants.countDocuments()'
