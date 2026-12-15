#!/bin/bash

{
output=""
valid_shells="^($( sed -rn '/^\//{s,/,\\\\/,g;p}' /etc/shells | paste -sd '|' - ))$"
awk -v pat="$valid_shells" -F: '$(NF) ~ pat {print $1 " " $(NF-1)}' /etc/passwd |

        (
        while read -r user home;
        do
                owner="$(stat -L -c %U "$home")"
                [ "$owner" != "$user" ] && output="$output\n - User \"$user\" home directory \"$home\" is owned by user \"$owner\""
        done

                if [ -z "$output" ];
                then
                        echo -e "* PASSED: - All local interactive users have a home directory\n"
                else

                echo -e "\n* FAILED: $output\n"
                fi
        )
}