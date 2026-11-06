#!/bin/bash
# Pin the default route to the bridged NIC (enp0s9); NAT and host-only never own it.
set -u
for d in enp0s3 enp0s8 enp0s9; do
  nmcli -t dev show "$d" >/dev/null 2>&1 || { echo "fix-default-route: $d not present, skipping"; exit 0; }
done

NAT=$(nmcli -g GENERAL.CONNECTION dev show enp0s3)
HOST=$(nmcli -g GENERAL.CONNECTION dev show enp0s8)
BR=$(nmcli -g GENERAL.CONNECTION dev show enp0s9)

nmcli con mod "$NAT"  ipv4.never-default yes ipv4.ignore-auto-dns yes ipv6.never-default yes ipv6.ignore-auto-dns yes
nmcli con mod "$HOST" ipv4.gateway "" ipv4.never-default yes ipv6.never-default yes
nmcli con mod "$BR"   ipv4.route-metric 50 ipv6.route-metric 50

nmcli dev reapply enp0s3; nmcli dev reapply enp0s8; nmcli dev reapply enp0s9
ip route show default