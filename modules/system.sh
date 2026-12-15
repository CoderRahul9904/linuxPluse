#!/bin/bash

# ==========================================
# LinuxPulse - System Information Module
# ==========================================

# 1. Get hostname
get_hostname() {
    hostname
}

show_system_info() {

    echo "=========================================="
    echo "       LinuxPulse - SYSTEM INFORMATION"
    echo "=========================================="

    echo "Hostname: $(get_hostname)"
}