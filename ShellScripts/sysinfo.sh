cat << 'EOF' > ShellScripts/sysinfo.sh
#!/bin/bash
# Author: Ashmit Aman
# Description: Prints a formatted system information report.

echo "=========================================="
echo "System Information Report"
echo "Name: Ashmit Aman | Roll No: 2601010057"
echo "Date: $(date)"
echo "=========================================="

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc)
echo "CPU Model : $CPU_MODEL"
echo "CPU Cores : $CPU_CORES"

MEM_INFO=$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s", $2, $3}')
echo "Memory    : $MEM_INFO"

echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo "=========================================="
echo "Report generated successfully."
EOF
chmod +x ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
cat ShellScripts/sysinfo_output.txt
