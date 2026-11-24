#!/bin/bash
set -e

if [ -f /home/lego-dataset.json ]; then
  echo "Importing LEGO dataset into MongoDB (test.lego)..."
  mongoimport --db test --collection lego --drop --file /home/lego-dataset.json
  echo "LEGO dataset successfully imported!"
else
  echo "WARNING: /home/lego-dataset.json not found. Place it next to docker-compose.yml and run 'docker compose down -v && docker compose up -d'."
fi