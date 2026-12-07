# Step 2: Automated EC2 Configuration with Ansible

## Algorithm: Configure EC2 Node via Ansible
1. Define target EC2 host (`3.133.235.208`) and SSH authentication in `ansible/inventory.ini`.
2. Verify reachability from the control node using `ansible ... -m ping`.
3. Connect with root privileges (`become: true`) via `ansible-playbook`.
4. Refresh APT repositories and install base prerequisites (`curl`, `ca-certificates`, `gnupg`, `lsb-release`).
5. Provision and enable a 1 GiB swap file (`/swapfile`) and add it to `/etc/fstab` to reduce out-of-memory risk on the `t2.micro` instance.
