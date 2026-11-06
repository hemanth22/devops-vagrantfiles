crictl ps -a
crictl pull registry.k8s.io/pause:3.10
ctr -n k8s.io containers ls
ctr -n k8s.io images pull registry.k8s.io/pause:3.10
