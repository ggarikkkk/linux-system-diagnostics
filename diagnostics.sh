#!/bin/bash

set -u
set -o pipefail

section(){
	printf '========== %s ==========\n' "$1"
}

system_info(){
	section "System"
	echo "hostname: $(hostname)"
	echo "date: $(date)"
	printf 'Boot time: %s \n' "$(uptime -s)"
	printf 'uptime: %s \n' "$(uptime -p)"
}


cpu_info(){
	printf '\n' 
	section "CPU"
	echo "Logic cpu: $(nproc)"
	printf 'Load average: %s' "$(uptime | awk -F 'load average: ' '{print $2}')"
	printf '\n' 
	ps -eo pid,user,%cpu,%mem,stat,comm --sort=-%cpu | head -6
}	
#RAM operating status
ram_info(){
    printf '\n'
    free -h | awk '
    $1 == "Mem:" {
        print "========== RAM =========="
        printf "Total RAM: %s\n", $2
        printf "Used RAM: %s\n", $3
        printf "Free RAM: %s\n", $4
        printf "Available RAM: %s\n", $NF
    }

    $1 == "Swap:" {
        print ""
        print "========== SWAP =========="
        printf "Total SWAP: %s\n", $2
        printf "Used SWAP: %s\n", $3
        printf "Free SWAP: %s\n", $4
    }'
}
disk_info(){
	printf '\n' 
	section "Disk"
	df -hT -x tmpfs -x overlay -x rootfs
}

systemd_info(){
	local count
	local failed_services
	failed_services=$(systemctl --failed --type=service --no-legend --plain)
	printf '\n'
	section "Systemd"
	
	if [ -z "$failed_services" ]; then
		count=0
		echo "Failed services: $count"
		echo "No failed services"
	else
		count=$(printf '%s\n' "$failed_services" | wc -l)
		echo "Failed services: $count"
		echo "$failed_services"
	fi	
}

logs_info(){
	printf '\n'
	section "LOGS"
	local result
	result=$(journalctl -b -p err --no-pager)
	if [ -z "$result" ]; then
		echo "No errors found"
	else
		echo "Last 10 system errors"
		printf '%s\n' "$result" | tail -10
	fi
}

network_info(){
	printf '\n'
    section "NETWORK"
	printf 'Network interfaces:\n'	    
	ip -br a
    printf '\n'
	printf 'Routing table:\n'
	ip route
	printf '\n'
	printf 'Listening ports:\n'
	ss -tlnup
	
}

system_info
cpu_info
ram_info
disk_info
systemd_info
logs_info
network_info
