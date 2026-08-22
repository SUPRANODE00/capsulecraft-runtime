#!/usr/bin/env bash
# SUPRANODE00 - Equilibrium Index Synchronizer
TARGET_DIR="$HOME/db/equilibrium/root_folder"
mkdir -p "$TARGET_DIR"

if [ -f "rootB_node.json" ]; then
    cp rootB_node.json "$TARGET_DIR/"
    echo "[SYNC] Equilibrium union index updated successfully via stream pipeline."
else
    echo "[!] rootB_node.json not found in current directory."
fi
