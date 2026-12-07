# EasyPay DevOps Capstone — Test Cases & Execution Results

| TC ID | Test Scenario | Steps Executed | Expected Result | Actual Result | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| TC-01 | AWS Infrastructure Provisioning | `terraform apply` for VPC, subnet, security groups, EC2 (`3.133.235.208`), Elastic IP, and ALB | Resources provisioned without errors | VPC, EC2, EIP, and ALB created | Pass |
| TC-02 | Ansible Host & Swap Setup | Run Ansible playbook against `easypay_nodes` | Packages installed and swap configured | Playbook succeeded cleanly | Pass |
| TC-03 | Kubernetes Cluster Health | `kubectl get nodes` and `kubectl get pods -n kube-system` | Control-plane node `Ready` with Flannel & CoreDNS running | `ip-172-31-12-85` `Ready` (`v1.31.14`) | Pass |
| TC-04 | Frontend & Redis DB Pods + NetworkPolicy | Deploy `easypay-db` (Redis) and `easypay-frontend` (Nginx) in `easypay` + apply `allow-frontend-to-db` | Pods `Running` and policy applied | Pods running; Redis ingress restricted to frontend | Pass |
| TC-05 | RBAC Permissions for `easypay-pod-user` | Run `kubectl --kubeconfig ~/.kube/easypay-pod-user.config auth can-i <verb> pods` | `yes` in `easypay` for pod verbs; `no` in `default` | `create/list/update/delete` `yes` in `easypay`; `no` in `default` | Pass |
| TC-06 | ETCD Snapshot & Verification | `etcdctl snapshot save` and `etcdctl snapshot status --write-out=table` | Snapshot saved and valid table output returned | Saved to `/var/lib/etcd-backup/easypay-etcd-snapshot.db` (Rev `4204`, `956` keys, `1.7 MB`) | Pass |
| TC-07 | HPA 50% CPU & Memory Configuration | Deploy `metrics-server`, `easypay-frontend` Deployment, and `easypay-frontend-hpa` | HPA active with `50%` CPU and `50%` memory targets | `easypay-frontend-hpa` active (`cpu: 0%/50%, memory: 3%/50%`, `minReplicas: 1`, `maxReplicas: 3`) | Pass |
