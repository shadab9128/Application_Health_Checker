#!/bin/bash

# -----------------------------
# Application Health Checker
# -----------------------------

# Configurations
APP_URL="${1:-http://localhost:8080}"  # URL passed as argument, default to localhost
LOG_FILE="$HOME/application_health.log"
TIMEOUT=5  # seconds for curl timeout

# Function to log messages
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') : $1" | tee -a "$LOG_FILE"
}

# Function to check application status
check_app_status() {
    # Get HTTP status code
    http_code=$(curl -o /dev/null -s -w "%{http_code}" --max-time $TIMEOUT "$APP_URL")

    if [[ "$http_code" -ge 200 && "$http_code" -lt 300 ]]; then
        log_message "Application at $APP_URL is UP ✅ (HTTP $http_code)"
        return 0
    else
        log_message "Application at $APP_URL is DOWN ⚠️ (HTTP $http_code)"
        return 1
    fi
}

# -----------------------------
# Main script logic
# -----------------------------
log_message "Checking application health for $APP_URL..."
check_app_status

