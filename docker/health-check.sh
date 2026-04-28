#!/bin/bash
# Cek health semua container
# Cara pakai: ./health-check.sh

CONTAINERS=("prometheus" "grafana" "node-exporter")

echo "🔍 Checking container health..."
echo "================================"

ALL_OK=true

for container in "${CONTAINERS[@]}"; do
  STATUS=$(docker inspect --format='{{.State.Status}}' "$container" 2>/dev/null)
  
  if [ "$STATUS" == "running" ]; then
    echo "✅ $container — running"
  else
    echo "❌ $container — $STATUS (harusnya running!)"
    ALL_OK=false
  fi
done

echo "================================"
if [ "$ALL_OK" = true ]; then
  echo "✅ Semua container sehat!"
else
  echo "⚠️  Ada container yang bermasalah!"
  echo "   Jalankan: docker compose up -d"
fi