nmcli connection modify enp0s8 ipv4.gateway "" ipv4.never-default yes
nmcli device reapply enp0s8
ip route del default via 192.168.56.1 dev enp0s8 2>/dev/null || true
#nmcli connection modify enp0s8 ipv4.gateway "" ipv4.never-default yes
#nmcli -g ipv4.method,ipv4.gateway,ipv4.never-default connection show enp0s8
#nmcli device reapply enp0s8
#nmcli connection modify enp0s9 ipv6.method disabled && nmcli device reapply enp0s9
# Host-only adapter: it must not provide an internet gateway
#nmcli connection modify enp0s8 ipv4.never-default yes ipv4.gateway ""
# Bridged adapter: use the LAN gateway for internet access
#nmcli connection modify enp0s9 ipv4.never-default no ipv4.route-metric 100
#nmcli con mod "Wired connection 1" ipv6.never-default yes
#nmcli con up "Wired connection 1"
#nmcli -g ipv4.never-default,ipv4.gateway con show enp0s8
#nmcli -g ipv4.never-default con show enp0s9
#nmcli con mod enp0s8 ipv4.never-default yes ipv4.gateway ""
#nmcli con up enp0s8