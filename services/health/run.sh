#!/bin/bash
# Robot Health Monitoring Service
# This script runs the health monitoring service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting health monitoring service..."

# TODO: Add your health monitoring service startup command here
# Example: python3 main.py or ./health-monitor

# Keep the service running (placeholder - replace with actual service)
while true; do
    echo "Health service running..."
    sleep 60
done
