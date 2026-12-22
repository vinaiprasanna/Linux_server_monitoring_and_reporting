
#!/bin/bash

# Project directories
BASE_DIR="$HOME/server-monitor"
SCRIPT_DIR="$BASE_DIR/scripts"
LOG_DIR="$BASE_DIR/logs"
REPORT_DIR="$BASE_DIR/reports"

LOG_FILE="$LOG_DIR/monitor.log"
REPORT_FILE="$REPORT_DIR/health_report.txt"

# Create directories if missing
mkdir -p "$LOG_DIR" "$REPORT_DIR"

# Function: Log messages
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

# Function: Run monitoring modules
run_module() {
    local module="$1"

    if [ ! -x "$SCRIPT_DIR/$module" ]; then
        echo "ERROR: $module is missing or not executable."
        log_message "ERROR: $module is missing or not executable."
        return 1
    fi

    echo
    echo "Running $module..."
    "$SCRIPT_DIR/$module"
}

# Start monitoring
echo "===================================="
echo "       LINUX SERVER HEALTH REPORT"
echo "===================================="

log_message "Monitoring started"

# Start report
{
    echo "===================================="
    echo "       LINUX SERVER HEALTH REPORT"
    echo "===================================="
    echo "Report Generated: $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Hostname: $(hostname)"
    echo "Uptime: $(uptime -p)"
    echo
} > "$REPORT_FILE"

# CPU monitoring
{
    echo "CPU MONITORING"
    echo "--------------"
    "$SCRIPT_DIR/cpu.sh"
    echo
} >> "$REPORT_FILE" 2>&1

# Memory monitoring
{
    echo "MEMORY MONITORING"
    echo "-----------------"
    "$SCRIPT_DIR/memory.sh"
    echo
} >> "$REPORT_FILE" 2>&1

# Disk monitoring
{
    echo "DISK MONITORING"
    echo "---------------"
    "$SCRIPT_DIR/disk.sh"
    echo
} >> "$REPORT_FILE" 2>&1

# Process monitoring
{
    echo "PROCESS MONITORING"
    echo "------------------"
    "$SCRIPT_DIR/process.sh"
    echo
} >> "$REPORT_FILE" 2>&1

# Finish report
{
    echo "===================================="
    echo "Monitoring completed."
    echo "===================================="
} >> "$REPORT_FILE"

log_message "Monitoring completed"

echo "Monitoring completed successfully."
echo "Report saved at: $REPORT_FILE"
echo "Log saved at: $LOG_FILE"
