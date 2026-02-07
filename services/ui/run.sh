#!/bin/bash
# Robot UI Service
# This script runs the UI service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting UI service..."

# TODO: Add your UI service startup command here
# Example: python3 main.py or npm start

# Keep the service running (placeholder - replace with actual service)
while true; do
    echo "UI service running..."
    sleep 60
done
