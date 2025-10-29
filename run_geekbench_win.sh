#!/bin/bash
set -e

wget -q https://cdn.geekbench.com/Geekbench-6.5.0-WindowsSetup.exe -O Geekbench-6.5.0-WindowsSetup.exe

wine Geekbench-6.5.0-WindowsSetup.exe /S

GB_EXE_PATH="$HOME/.wine/drive_c/Program Files (x86)/Geekbench 6/geekbench_avx2.exe"

if [ ! -f "$GB_EXE_PATH" ]; then
    echo "Geekbench executable not found:"
    echo "$GB_EXE_PATH"
    exit 1
fi

wine "$GB_EXE_PATH"
