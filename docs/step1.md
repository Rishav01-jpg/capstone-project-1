# Step 1: Infrastructure Provisioning (Terraform)

## Algorithm: Provision AWS Cluster Networking and Compute
1. Initialize Terraform (`terraform init`) and load the AWS provider for region `us-east-2`.
2. Look up the latest Ubuntu 24.04 LTS AMI in `us-east-2`.
3. Create an EC2 key pair (`easypay-lab-key`) from the local SSH public key.
4. Create a Security Group (`easypay-ha-sg`) allowing inbound TCP port `22` (SSH) and port `80` (HTTP), and all outbound traffic.
5. Launch a `t2.micro` EC2 instance (`i-0cb3bb4f172ea3a43`) in `subnet-0bd5fba60da003d3d` (`us-east-2a`).
6. Allocate an Elastic IP (`3.133.235.208`) and associate it with the EC2 instance.
7. Create an Application Load Balancer (`easypay-ha-alb`) across `subnet-0bd5fba60da003d3d` and `subnet-0ca373e25191dac08` and output the Elastic IP and ALB DNS name.

## Provisioned Resources
- **Region:** `us-east-2`
- **VPC:** `vpc-0929a739fc7116d08`
- **Instance Type:** `t2.micro` (1 vCPU, ~1 GiB RAM — constrained by sandbox quota)
- **Instance ID:** `i-0cb3bb4f172ea3a43`
- **Elastic IP:** `3.133.235.208`
- **ALB DNS Name:** `easypay-ha-alb-394849360.us-east-2.elb.amazonaws.com`
