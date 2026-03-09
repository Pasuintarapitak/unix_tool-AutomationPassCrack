#!/bin/bash




if find ./ -type f -name "nmap-list.txt" 1>/dev/null 2>&1 ; then
        read -p "You had done an nmap scan. Do you want to scan this network again? (y/n) : "
        if [[ $REPLY -eq "y" || $REPLY -eq "Y" ]];then
                #nmap result to file
                sudo nmap -sS -T5- "$IP" -o "nmap-list.txt"
        fi
fi
