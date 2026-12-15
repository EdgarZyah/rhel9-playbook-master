#!/bin/bash

{
NC='\033[0m' #No Color
RED='\033[0;31m' #Red
GRN='\033[0;32m' #Green
ORG='\033[0;33m' #Orange

output=""
fname=".forward"
valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -s -d '|' - ))$"

awk -v pat="$valid_shells" -F: '$(NF) ~ pat {print $1 " " $(NF-1)}' /etc/passwd |
   (
    while read -r user home;
       do
          [ -f "$home/$fname" ] && output="$output\n - User \"$user\" file: \"$home/$fname\" exists"
       done

       if [ -z "$output" ];
	   then
           echo -e "\n${GRN}** PASSED${NC}: - No local interactive users have \"$fname\" files in their home directory\n"
	   else
	       echo -e "\n${GRN}** FAILED${NC}:\n$output\n"
       fi
   )
}