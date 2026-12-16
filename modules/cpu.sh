!#/bin/bash

echo "=========================================="
echo "       CPU MONITORING REPORT"
echo "=========================================="

get_cpu_model_name(){
    grep -m 1 'model name' /proc/cpuinfo | awk -F: '{print $2}' | sed 's/^[ \t]*//'
}

get_architecture_name(){
    uname -m
}

get_cpu_cores(){
    grep -c ^processor /proc/cpuinfo
}

get_logical_processors(){
    grep -m 1 '
}

