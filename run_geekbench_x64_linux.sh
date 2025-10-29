#!/bin/bash
set -e

wget -q https://cdn.geekbench.com/Geekbench-6.5.0-Linux.tar.gz -O Geekbench-6.5.0-Linux.tar.gz

unar Geekbench-6.5.0-Linux.tar.gz

GB_PATH_LINUX_X64="./Geekbench-6.5.0-Linux/geekbench_avx2"

if [ ! -f "$GB_PATH_LINUX_X64" ]; then
    echo "Geekbench executable not found:"
    echo "$GB_PATH_LINUX_X64"
    exit 1
fi

chmod +x "$GB_PATH_LINUX_X64"

$runx64 "$GB_PATH_LINUX_X64"
