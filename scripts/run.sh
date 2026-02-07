#!/bin/bash
# Master robot service run script
# This script restarts all individual robot services

set -e

# Load environment variables
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/env.sh"

echo "Starting robot services..."

for service in "${SERVICE_NAMES[@]}"; do
    echo "Restarting $service..."
    systemctl restart "$service.service"
done

echo "All robot services started."
