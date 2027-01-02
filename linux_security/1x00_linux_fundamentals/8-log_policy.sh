#!/bin/bash
mkdir -p "$1" && chown root:$2 "$1" && chmod 2750 $1 && echo -e "${1%/}/*.log {\n daily\n rotate 7\n missingok\n create 0640 root $2\n}" > /etc/logrotate.d/app
