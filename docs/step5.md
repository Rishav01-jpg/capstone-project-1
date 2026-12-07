# Step 5: Create RBAC User with Pod Permissions

## Algorithm
1. Generate a 2048-bit RSA private key (`easypay-pod-user.key`) and CSR (`easypay-pod-user.csr`) with `CN=easypay-pod-user` and `O=easypay-devs`.
2. Sign the CSR with the Kubernetes cluster CA (`/etc/kubernetes/pki/ca.crt` and `ca.key`) to produce `easypay-pod-user.crt`.
3. Define a `Role` (`easypay-pod-manager`) in namespace `easypay` allowing `get`, `list`, `watch`, `create`, `update`, `patch`, and `delete` on `pods`.
4. Bind `easypay-pod-user` to `easypay-pod-manager` via `RoleBinding` (`bind-easypay-pod-user`) in `easypay`.
5. Configure `~/.kube/easypay-pod-user.config` and verify permissions using `kubectl auth can-i` in `easypay` (`yes`) and `default` (`no`).
