#!/usr/bin/env bash

# Use the first argument as the service name, defaulting to "nginx" if omitted
SERVICE="${1:-nginx}"

# Validate input: allow only valid systemd unit name characters and reject flag-like inputs
if [[ ! "$SERVICE" =~ ^[a-zA-Z0-9._@-]+$ ]] || [[ "$SERVICE" == -* ]]; then
    echo "ERROR: Invalid service name provided." >&2
    exit 1
fi

# Check service status using '--' to prevent argument injection
if systemctl is-active --quiet -- "$SERVICE"; then
    echo "SUCCESS: $SERVICE service is running."
    exit 0
else
    echo "ERROR: $SERVICE service is not running." >&2
    exit 1
fi

