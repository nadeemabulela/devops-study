#!/bin/bash

if systemctl is-active --quiet nginx; then
    echo "SUCCESS: Nginx service is running."
    exit 0
else
    echo "ERROR: Nginx service is not running." >&2
    exit 1
fi
