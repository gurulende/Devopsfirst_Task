#!/bin/bash

#######################################
#user: Gurushant
#
#Date: 27/12/2026
#
#version: 1
#
#work: this script will check the health of server
#
####################################################



set -eo pipefail

echo "Date: $(date)"
echo "DATE: $(date)"usa
echo "Host: $(hostname)"
echo "user: $(whoami)"

echo " __disk__"
df -h

echo "__memory__"
free -h

if ss -tuln | grep -q ':8000'; then
	echo "port is 8000"
else
	echo "port 8000 is free"
fi


usage=$(df --output=pcent / | tail -1 | tr -dc '0-9')
if [ "$usage" -gt 80 ]; then
	echo "warning disk is ${usage}% full"
fi


uptime -p

