# Step 5: Create RBAC User with Pod Permissions

## Algorithm: Configure Client Certificate, Role, and RoleBinding for Pod Access
1. Generate a private key and certificate signing request (CSR) for `easypay-pod-user` (`O=easypay-devs`).
2. Sign the CSR with the Kubernetes cluster CA (`/etc/kubernetes/pki/ca.crt` and `ca.key`) to issue `easypay-pod-user.crt`.
3. Create a namespaced `Role` (`easypay-pod-manager`) in `easypay` granting `get`, `list`, `watch`, `create`, `update`, `patch`, and `delete` on `pods`.
4. Bind `easypay-pod-user` to `easypay-pod-manager` in `easypay` via `RoleBinding` (`bind-easypay-pod-user`).
5. Create `~/.kube/easypay-pod-user.config` and verify pod access in `easypay` (`yes`) versus restricted access in `default` (`no`).
