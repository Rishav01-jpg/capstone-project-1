# Final Specification Document — EasyPay High-Availability DevOps Infrastructure

## 1. Project and Tester Details
- **Project Name:** Course-end Project 1 — EasyPay High-Availability DevOps Infrastructure
- **Tester / Author:** Rishav Kumar Mishra
- **Cloud & Cluster Environment:** AWS (`us-east-2`), EC2 instance `i-0cb3bb4f172ea3a43` (`3.133.235.208`), Application Load Balancer, Elastic IP, Kubernetes `v1.31.14` (`kubeadm` + Flannel)

## 2. Concepts Used
- **Infrastructure as Code (IaC):** Declarative provisioning of networking, compute, load balancing, and Elastic IP via Terraform.
- **Configuration Management:** Automated OS and runtime setup via Ansible.
- **Containerization & Orchestration:** Running isolated application (`nginx:1.27-alpine`) and database (`redis:7-alpine`) workloads in namespace `easypay` on Kubernetes.
- **Network Segmentation:** Kubernetes `NetworkPolicy` restricting database ingress traffic to authorized frontend pods.
- **Identity & Access Management (RBAC):** X.509 client certificate authentication paired with namespace-scoped `Role` and `RoleBinding` (`easypay-pod-user`).
- **Backup & Disaster Recovery:** Point-in-time `etcdctl` v3 snapshots of cluster state.
- **Autoscaling & Observability:** Metrics Server and `HorizontalPodAutoscaler` (`autoscaling/v2`) scaling workloads when CPU or memory utilization exceeds `50%`.

## 3. GitHub Repository Link
- **Repository:** `https://github.com/Rishav01-jpg/capstone-project-1`

## 4. Conclusion: Enhancing EasyPay & Unique Selling Points (USPs)
To eliminate intermittent database timeouts during wallet top-ups and checkout flows, EasyPay benefits from separating stateless frontend replicas from stateful data stores, enforcing least-privilege network and RBAC boundaries, maintaining regular `etcd` backups, and scaling automatically when CPU or memory crosses `50%`. For multi-node production rollouts, adding a multi-AZ worker pool, managed/replicated database storage, and automated snapshot off-site archiving further strengthens resilience.

### Unique Selling Points (USPs)
1. **Resilient Wallet Transaction Path:** Decoupled frontend scaling and controlled database access reduce timeout risk during peak payment bursts.
2. **Defense-in-Depth Security:** Least-privilege RBAC (`easypay-pod-user` scoped to `easypay` pods) and `NetworkPolicy` isolation protect sensitive payment data flows.
3. **Rapid Recovery & Elasticity:** Verified `etcd` snapshots pair with 50% CPU/memory HPA thresholds to recover quickly and adapt to traffic spikes cost-effectively.
