#!/bin/bash
set -e

wget -q https://cdn.geekbench.com/Geekbench-6.5.0-LinuxARMPreview.tar.gz -O Geekbench-6.5.0-LinuxARMPreview.tar.gz

unar Geekbench-6.5.0-LinuxARMPreview.tar.gz

GB_PATH_LINUX_ARM64="./Geekbench-6.5.0-LinuxARMPreview/geekbench_aarch64"

if [ ! -f "$GB_PATH_LINUX_ARM64" ]; then
    echo "Geekbench executable not found:"
    echo "$GB_PATH_LINUX_ARM64"
    exit 1
fi

chmod +x "$GB_PATH_LINUX_ARM64"

"$GB_PATH_LINUX_ARM64"
