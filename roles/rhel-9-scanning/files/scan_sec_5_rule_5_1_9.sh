#!/bin/bash

{
   if rpm -q at >/dev/null;
   then
      [ -e /etc/at.deny ] && echo "Result: FAIL - at.deny is Exists"
   
      if [ ! -e /etc/at.allow ];
      then
         echo "Result: FAIL - at.allow Doesn't Exist"
      else
         ! stat -Lc "%a" /etc/at.allow | grep -Eq "[0,2,4,6]00" && echo "Result: FAIL: at.allow Mode is Too Permissive"
         ! stat -Lc "%u:%g" /etc/at.allow | grep -Eq "^0:0$" && echo "Result: FAIL - at.allow Owner and/or Group is Not root"
      fi
	  
	  if [ ! -e /etc/at.deny ] && [ -e /etc/at.allow ] && stat -Lc "%a" /etc/at.allow | grep -Eq "[0,2,4,6]00" && stat -Lc "%u:%g" /etc/at.allow | grep -Eq "^0:0$";
	  then
	     echo "Pass"
      fi
   
   else
       echo "Result: PASS - at is Not Installed on the System"
   fi
}