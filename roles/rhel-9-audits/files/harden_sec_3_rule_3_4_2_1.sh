#!/bin/bash

### Remediation script
# Section 3 -  Rule 3.4.2.1

{
l_zname="public" # <- Update to local site zone name if desired
l_zone=""

   if systemctl is-enabled firewalld.service | grep -q 'enabled';
   then
      l_zone="$(firewall-cmd --get-default-zone)"
      
      if [ "$l_zone" = "$l_zname" ]; then
         echo -e "\n - The default zone is set to: \"$l_zone\"\n - No remediation required"
      
      elif [ -n "$l_zone" ];
      then
         echo -e "\n - The default zone is set to: \"$l_zone\"\n - Updating default zone to: \"l_zname\""
         firewall-cmd --set-default-zone="$l_zname" 
      else
         echo -e "\n - The default zone is set to: \"$l_zone\"\n - Updating default zone to: \"l_zname\""
         firewall-cmd --set-default-zone="$l_zname"
      fi
   else
      echo -e "\n - FirewallD is not in use on the system\n - No remediation required"
   fi
}