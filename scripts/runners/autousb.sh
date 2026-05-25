#!/bin/bash
# autousb.sh
# Automatically mounts a connected USB drive to /usb.
# Intended to be run every minute via cron.
#
# Crontab entry:
#   */1 * * * * /home/cse056/runners/autousb.sh

LOG_FILE="/home/cse056/logs/autousb.log"

var=$(lsblk)

# If /usb is already mounted, exit silently
if [[ $var == *"usb"* ]]; then
    echo "Already mounted $(date)" > "$LOG_FILE"
    exit 0
fi

# If a block device sda is detected, mount it
if [[ $var == *"sda"* ]]; then
    sudo mount /dev/sda1 /usb
    echo "Mounted /dev/sda1 to /usb $(date)" >> "$LOG_FILE"
fi
