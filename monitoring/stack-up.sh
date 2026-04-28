#!/bin/bash
# Jalankan monitoring stack dan buka browser
# Cara pakai: ./stack-up.sh

MONITORING_DIR="$HOME/monitoring-stack"

echo "📊 Starting monitoring stack..."

# Masuk ke direktori monitoring
cd "$MONITORING_DIR" || exit 1

# Jalankan semua container
docker compose up -d

# Tunggu sebentar sampai siap
echo "⏳ Waiting for services..."
sleep 5

# Cek status
docker compose ps

echo ""
echo "✅ Monitoring stack jalan!"
echo "→ Prometheus : http://localhost:9090"
echo "→ Grafana    : http://localhost:3000"
echo "→ Login      : admin / admin123"