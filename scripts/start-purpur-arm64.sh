#!/usr/bin/env bash
# PiCoreSMP - Purpur Startup Script for 4GB ARM64 SBC (Orange Pi 4 Pro)
# Leaves ~1.6GB headroom for Linux kernel, Netty buffers, and filesystem cache.

set -euo pipefail

JAR_FILE="purpur.jar"
MIN_HEAP="2048M"
MAX_HEAP="2350M"

if [[ ! -f "$JAR_FILE" ]]; then
    echo "Error: $JAR_FILE not found in $(pwd)"
    exit 1
fi

echo "Starting PiCoreSMP (Purpur) with ${MAX_HEAP} max heap..."

exec java \
  -Xms${MIN_HEAP} \
  -Xmx${MAX_HEAP} \
  -XX:+UseG1GC \
  -XX:+ParallelRefProcEnabled \
  -XX:MaxGCPauseMillis=200 \
  -XX:+UnlockExperimentalVMOptions \
  -XX:+DisableExplicitGC \
  -XX:+AlwaysPreTouch \
  -XX:G1NewSizePercent=30 \
  -XX:G1MaxNewSizePercent=40 \
  -XX:G1HeapRegionSize=8M \
  -XX:G1ReservePercent=20 \
  -XX:G1HeapWastePercent=5 \
  -XX:G1MixedGCCountTarget=4 \
  -XX:InitiatingHeapOccupancyPercent=15 \
  -XX:G1MixedGCLiveThresholdPercent=90 \
  -XX:G1RSetUpdatingPauseTimePercent=5 \
  -XX:SurvivorRatio=32 \
  -XX:+PerfDisableSharedMem \
  -XX:MaxTenuringThreshold=1 \
  -Dusing.aikars.flags=https://emc.gs \
  -Daikars.new.flags=true \
  -jar "$JAR_FILE" --nogui
