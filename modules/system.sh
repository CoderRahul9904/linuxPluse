#!/bin/bash

# ==========================================
# LinuxPulse - System Information Module
# ==========================================

# 1. Get hostname
get_hostname() {
    hostname
}

get_os_info(){
    source /etc/os-release
    echo "$PRETTY_NAME"
}

get_kernel_version() {
    uname -r
}

get_architecture() {
    uname -m
}

get_uptime() {
    uptime -p
}

get_current_user() {
    whoami
}

get_date_time() {
    date "+%Y-%m-%d %H:%M:%S"
}

get_memory_info() {
    free -h
}

get_system_average_load(){
    awk '{print $1 $2 $3}' /proc/loadavg
}


show_system_info() {

    echo "=========================================="
    echo "       LinuxPulse - SYSTEM INFORMATION"
    echo "=========================================="

    printf "Hostname: %s\n" "$(get_hostname)"
    printf "Operating System: %s\n" "$(get_os_info)"
    printf "Kernel Version: %s\n" "$(get_kernel_version)"
    printf "Architecture: %s\n" "$(get_architecture)"
    printf "Uptime: %s\n" "$(get_uptime)"
    printf "Current User: %s\n" "$(get_current_user)"
    printf "Date & Time: %s\n" "$(get_date_time)"
    printf "Memory Info:\n%s\n" "$(get_memory_info)"
    printf "System Average Load: %s\n" "$(get_system_average_load)"

    echo "=========================================="
}