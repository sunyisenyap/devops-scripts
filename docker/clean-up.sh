#!/bin/bash
# Bersihin Docker resources yang nggak kepake
# Cara pakai: ./cleanup.sh

echo "🧹 Docker cleanup dimulai..."

# Hapus container yang stopped
echo "→ Hapus stopped containers..."
docker container prune -f

# Hapus image yang dangling
echo "→ Hapus dangling images..."
docker image prune -f

# Hapus volume yang nggak kepake
echo "→ Hapus unused volumes..."
docker volume prune -f

# Hapus network yang nggak kepake
echo "→ Hapus unused networks..."
docker network prune -f

echo "✅ Cleanup selesai!"
echo "💾 Space yang dibebasin:"
docker system df