nmcli connection show
nmcli connection modify "Wired connection 1" ipv4.never-default yes   # NAT: keep, but no default route
nmcli connection modify enp0s8 ipv4.never-default yes                 # Host-only: no default route
nmcli connection up "Wired connection 1"
nmcli connection up enp0s8

ip route del 160.79.104.10/32 2>/dev/null                             # temp route no longer needed
ip route | grep default                                               # should show only: default via 192.168.1.1 dev enp0s9


ls -lZ /etc/NetworkManager/system-connections/
lsattr /etc/NetworkManager/system-connections/enp0s8.nmconnection
ausearch -m avc -ts recent 2>/dev/null | grep -i nmconnection | tail -3

restorecon -Rv /etc/NetworkManager/system-connections/
nmcli connection modify enp0s8 ipv4.never-default yes
nmcli connection up enp0s8

nmcli -g ipv4.never-default connection show "Wired connection 1"
nmcli -g ipv4.never-default connection show enp0s8
ip route | grep default     # want only: default via 192.168.1.1 dev enp0s9