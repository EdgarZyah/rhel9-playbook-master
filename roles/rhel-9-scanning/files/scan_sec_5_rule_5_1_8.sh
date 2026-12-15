#!/bin/bash

{
   if rpm -q cronie >/dev/null; then
      [ -e /etc/cron.deny ] && echo "FAIL: cron.deny is Exists"
      
	  if [ ! -e /etc/cron.allow ];
	  then
         echo "FAIL: cron.allow Doesn't Exist"
      else
         ! stat -Lc "%a" /etc/cron.allow | grep -Eq "[0,2,4,6]00" && echo "FAIL: cron.allow Mode is Too Permissive"
         ! stat -Lc "%u:%g" /etc/cron.allow | grep -Eq "^0:0$" && echo "FAIL: cron.allow Owner and/or Group Not root"
      fi
      
	  if [ ! -e /etc/cron.deny ] && [ -e /etc/cron.allow ] && stat -Lc "%a" /etc/cron.allow | grep -Eq "[0,2,4,6]00" && stat -Lc "%u:%g" /etc/cron.allow | grep -Eq "^0:0$";
	  then
         echo "PASS"
      fi
	  
   else
      echo "PASS: cron is Not Installed on the System"
   fi
}