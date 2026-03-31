# Python Open Source Audit

This repository contains an audit of the Python programming language, focusing on checking its installation, environment, disk footprints, and logs on a Linux system.

## Scripts Included
1. `script1_system_identity.sh`: Shows the system and user information, noting that Python is open-source under the Python Software Foundation (PSF) License.
2. `script2_python_inspector.sh`: Checks if Python 3 is installed, its version, license info, and prints a philosophy note.
3. `script3_disk_audit.sh`: Audits disk footprints and permissions for Python directories (`/usr/bin/python3`, `/usr/lib/python3*`, `/etc/python*`).
4. `script4_log_analyzer.sh`: Analyzes system logs (e.g., `/var/log/syslog`) for Python-related occurrences or errors.
5. `script5_manifesto.sh`: An interactive script that creates a personalized Open Source Manifesto based on user input.

## How to Run
Make sure you are on a Linux machine or using WSL.
1. Make all scripts executable: `chmod +x *.sh`
2. Run any script, e.g., `./script1_system_identity.sh`
