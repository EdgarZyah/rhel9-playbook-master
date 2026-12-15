#!/bin/bash

for interactve_users in $(egrep -v '#|shutdown|halt|sync|false|nobody|nologin' /etc/passwd | cut -d ':' -f1)
	do grep '!' /etc/shadow | grep $interactve_users
done