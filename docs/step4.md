# Step 4: Configure Application & Database Pods and NetworkPolicy

## Algorithm: Deploy Frontend/Database Workloads and Restrict DB Ingress
1. Create the `easypay` namespace.
2. Deploy the database pod (`easypay-db`, label `app: easypay-db`) with `10m` CPU request for `t2.micro` scheduling and expose it via ClusterIP Service `easypay-db` on port `6379`.
3. Deploy the frontend application pod (`easypay-frontend`, label `app: easypay-frontend`) with `10m` CPU request and expose it via ClusterIP Service `easypay-frontend` on port `80`.
4. Apply a `NetworkPolicy` (`allow-frontend-to-db`) on `app: easypay-db` pods that allows ingress on TCP port `6379` only from pods matching `app: easypay-frontend`.
5. Verify both pods are `1/1 Running` and confirm TCP connectivity from `easypay-frontend` to `easypay-db:6379`.
