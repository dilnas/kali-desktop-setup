#!/bin/bash
# Lists nearby WiFi networks sorted by signal strength, for conky.
nmcli -t -f IN-USE,SSID,SIGNAL,RATE dev wifi list --rescan yes 2>/dev/null \
  | sort -t: -k3 -rn \
  | head -8 \
  | awk -F: '{
      ssid=$2; sig=$3; rate=$4;
      if (ssid=="") ssid="(hidden)";
      color="red";
      if (sig+0>=70) color="green";
      else if (sig+0>=40) color="yellow";
      printf "${color grey}%-15.15s${color} ${color %s}%3s%%${color} ${color grey}%s${color}\n", substr(ssid,1,15), color, sig, rate
  }'
