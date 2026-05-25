#!/bin/bash
# run_password_manager.sh
# Starts the Django password manager server if it is not already running.
# Intended to be run every minute via cron.
#
# Crontab entry:
#   */1 * * * * /home/cse056/runners/run_password_manager.sh

LOG_FILE="/home/cse056/logs/passman.log"
APP_PATH="/home/cse056/passman/src/manage.py"
PORT=9001

var=$(netstat -antu | grep "$PORT")

if [[ $var == *"$PORT"* ]]; then
    echo "Already running on port $PORT — $(date)" > "$LOG_FILE"
    exit 0
else
    echo "Starting password manager — $(date)" >> "$LOG_FILE"
    python "$APP_PATH" runserver "0.0.0.0:$PORT" >> "$LOG_FILE" 2>&1
fi
