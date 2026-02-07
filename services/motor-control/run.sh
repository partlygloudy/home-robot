#!/bin/bash
# Robot Motor Control Service
# This script runs the motor control service

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Starting motor control service..."

# TODO: Add your motor control service startup command here
# Example: python3 main.py or ./motor-controller

# Keep the service running (placeholder - replace with actual service)
while true; do
    echo "Motor control service running..."
    sleep 60
done
