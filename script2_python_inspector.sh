#!/bin/bash
# Script 2: Python Package Inspector

echo "======================================"
echo "    Python Package Inspector          "
echo "======================================"

# Is python3 installed?
if command -v python3 &> /dev/null; then
    echo "[✔] Python3 is installed."
    
    # Python version
    echo -e "\nVersion Details:"
    python3 --version
    
    # License info
    echo -e "\nLicense Information:"
    echo "Python is licensed under the PSF License Agreement."
    
    # Philosophy Note
    echo -e "\nPhilosophy Note:"
    echo "\"Python emphasizes readability and community over control.\""
else
    echo "[!] Python3 is NOT installed on this system."
fi

echo "======================================"
