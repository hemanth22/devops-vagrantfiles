## First create a VM without public network and without provision

## Once VM is created successfully then add public_network

__Note:__  

```text
Since VirtualBox 6.1.28 / Vagrant 2.2.18+, VirtualBox's host-only networking driver restricts what IP ranges you're allowed to create host-only adapters in — by default only 192.168.56.0/21 (i.e. 192.168.56.0–192.168.63.255) is permitted, plus a couple of other reserved private blocks. 193.16.16.x is a public IP range, not one of the allowed host-only blocks, so VirtualBox silently fails to properly bring up/reserve that address on the host-only adapter (enp0s8), and inside the guest nmcli then times out trying to activate the connection because there's no usable address for it — hence "IP configuration could not be reserved."
```

```text
If you specifically need 193.16.16.x (e.g. to match some existing config), 
tell VirtualBox to allow that range by creating/editing this file on the host:
Windows: C:\Users\<YourUser>\.VirtualBox\networks.conf
Add a line:
     * 193.16.16.0/24

or you can multiple ip address as below

Add a line:
* 193.16.0.0/16 192.168.56.0/21 193.17.0.0/16
```
