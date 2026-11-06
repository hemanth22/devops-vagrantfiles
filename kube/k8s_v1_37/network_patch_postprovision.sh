ip route show
nmcli connection show
nmcli connection modify "System eth2" ipv4.route-metric 100
nmcli connection modify "System eth0" ipv4.route-metric 300
echo "Reboot server with vagrant reload"


ping -I enp0s3 -c 10 google.com
ping -I enp0s9 -c 10 google.com
ping -I enp0s8 -c 10 google.com

nmcli connection modify "Wired connection 1" ipv4.route-metric 100
nmcli connection modify "Wired connection 2" ipv4.route-metric 300

# Ping using enp0s3
ping -I enp0s3 -c 5 8.8.8.8

# Ping using enp0s9
ping -I enp0s9 -c 5 8.8.8.8

# Ping using enp0s8
ping -I enp0s8 -c 5 8.8.8.8