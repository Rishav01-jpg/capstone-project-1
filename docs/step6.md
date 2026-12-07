# Step 6: Take Snapshot of ETCD Database

## Algorithm
1. Ensure `etcdctl` (`ETCDCTL_API=3`) is available on the control-plane host.
2. Target the local etcd endpoint `https://127.0.0.1:2379` using `/etc/kubernetes/pki/etcd/ca.crt`, `server.crt`, and `server.key`.
3. Save a consistent snapshot to `/var/lib/etcd-backup/easypay-etcd-snapshot.db`.
4. Verify snapshot integrity and metadata (`HASH`, `REVISION`, `TOTAL KEYS`, `TOTAL SIZE`) using `etcdctl snapshot status --write-out=table`.
