#!/bin/bash
# Script 1: System Identity Report

echo "======================================"
echo "    System Identity Report            "
echo "======================================"

# Linux info
echo "OS Information:"
cat /etc/os-release 2>/dev/null | grep -E "^PRETTY_NAME=" | cut -d '=' -f 2 | tr -d '"'

echo -e "\nKernel Version:"
uname -r

# User info
echo -e "\nCurrent User:"
whoami

echo -e "\nOpen Source Software Note:"
echo "Python is an open-source programming language."
echo "It is distributed under the Python Software Foundation (PSF) License."
echo "======================================"
