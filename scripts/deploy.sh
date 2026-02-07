#!/bin/bash
# Robot deployment script
# Updates codebase, rebuilds services, and restarts the robot

set -e

# Load environment variables
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/env.sh"

# Move to the project root directory and pull changes
echo "Pulling latest code from GitHub..."
cd "$SOURCE_DIR"
git pull origin main

# Call the build script of each component
for service in "${SERVICES[@]}"; do
    echo "Building $service service..."
    "$SOURCE_DIR/services/$service/build.sh"
done

# Update systemd service files
echo "Updating systemd service files..."
sudo cp "$SOURCE_DIR/systemd/robot.init" "$SYSTEMD_DIR/robot.service"
sudo cp "$SOURCE_DIR/systemd/robot-health.init" "$SYSTEMD_DIR/robot-health.service"
sudo cp "$SOURCE_DIR/systemd/robot-ui.init" "$SYSTEMD_DIR/robot-ui.service"
sudo cp "$SOURCE_DIR/systemd/robot-motor-control.init" "$SYSTEMD_DIR/robot-motor-control.service"

# Reload systemd to pick up changes
echo "Reloading systemd daemon..."
sudo systemctl daemon-reload

# Disable individual services (they are started by the master robot service)
echo "Configuring service autostart..."
for service_name in "${SERVICE_NAMES[@]}"; do
    sudo systemctl disable "$service_name.service" 2>/dev/null || true
done

# Enable the master robot service
sudo systemctl enable robot.service

# Restart the robot service (which will restart all individual services)
echo "Restarting robot service..."
sudo systemctl restart robot.service
echo "Robot service restarted"

echo "Deployment complete."