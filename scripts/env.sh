#!/bin/bash
# Environment configuration for robot scripts

# Directories
SOURCE_DIR="/home/jake/robot"
SYSTEMD_DIR="/etc/systemd/system"

# Service definitions
SERVICES=("health" "ui" "motor-control")
SERVICE_NAMES=("robot-health" "robot-ui" "robot-motor-control")
