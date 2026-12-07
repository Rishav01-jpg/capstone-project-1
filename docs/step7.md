# Step 7: Configure Autoscaling for >50% CPU or Memory Utilization

## Algorithm
1. Deploy Kubernetes `metrics-server` with `--kubelet-insecure-tls` and a `25m` CPU request suited to the single-node `t2.micro` environment.
2. Define `easypay-frontend` as a `Deployment` in namespace `easypay` with explicit CPU and memory `resources.requests` (`50m` CPU, `64Mi` memory).
3. Create an `autoscaling/v2` `HorizontalPodAutoscaler` (`easypay-frontend-hpa`) targeting `Deployment/easypay-frontend` with `minReplicas: 1`, `maxReplicas: 3`, and `averageUtilization: 50` on both `cpu` and `memory`.
4. Monitor `kubectl get hpa -n easypay` and `kubectl top pods -n easypay` to confirm live metric collection and scaling thresholds.
