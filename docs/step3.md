# Step 3: Install Docker and Kubernetes Cluster

## Algorithm: Install Docker and Initialize Single-Node Kubernetes Cluster
1. Disable swap and comment out swap entries in `/etc/fstab` for `kubeadm` compatibility.
2. Enable `overlay` and `br_netfilter` kernel modules and configure `sysctl` bridge/IP-forwarding rules.
3. Add Docker and Kubernetes APT repositories, install `conntrack`, `docker-ce`, `containerd.io`, `kubeadm`, `kubelet`, and `kubectl`, enable the `containerd` CRI plugin, and set `SystemdCgroup = true`.
4. Initialize the Kubernetes control plane (`kubeadm init --pod-network-cidr=10.244.0.0/16`) and copy `/etc/kubernetes/admin.conf` to `~/.kube/config`.
5. Deploy the Flannel CNI network add-on (`kube-flannel.yml`) and remove the `control-plane` taint so pods can schedule on the single node.
