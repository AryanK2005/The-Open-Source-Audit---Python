#!/bin/bash
# Script 3: Disk & Permission Auditor

echo "======================================"
echo "    Disk & Permission Auditor         "
echo "======================================"

# Target directories to check
DIRECTORIES=("/usr/bin/python3" "/usr/lib/python3" "/etc/python")

for DIR in "${DIRECTORIES[@]}"; do
    echo -e "\nChecking: $DIR"
    
    # We use wildcard search to cover cases like /usr/lib/python3.x
    # -d checks if standard root directory exists, or ls checks its wildcard paths
    if ls -1d ${DIR}* > /dev/null 2>&1; then
        # Show permissions and sizes
        ls -lh -d ${DIR}* | awk '{print "Size: " $5, "| Permissions: " $1, "| Path: " $9}'
    else
        echo " -> Not found on this system."
    fi
done

echo "======================================"
