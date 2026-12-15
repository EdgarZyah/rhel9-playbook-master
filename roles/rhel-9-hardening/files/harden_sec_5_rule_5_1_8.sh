#!/bin/bash

### Remediation script
# Section 5 - Rule 5.1.8

{
   if rpm -q cronie >/dev/null;
   then
      [ -e /etc/cron.deny ] && rm -f /etc/cron.deny
      [ ! -e /etc/cron.allow ] && touch /etc/cron.allow 
      chown root:root /etc/cron.allow
      chmod u-x,go-rwx /etc/cron.allow

   else
      echo "cron is not installed on the system"
   fi
}