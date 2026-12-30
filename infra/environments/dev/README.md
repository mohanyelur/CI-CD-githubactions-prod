# Development environment – us-east-1

This is the main Terraform root module for the development AWS environment.

## Remote backend

- Bucket: ci-cd-githubactions-prod-tfstate-791359099345-us-east-1
- State key: dev/terraform.tfstate
- Region: us-east-1
- Encryption: enabled
- Locking: S3 native lockfile (use_lockfile = true)

## Implemented infrastructure

- VPC 10.20.0.0/16
- Public and private subnets in two Availability Zones
- Internet Gateway and route tables
- One NAT Gateway for private-subnet outbound access (lab cost-saving design, not multi-AZ HA)
- EKS cluster IAM role and managed worker-node IAM role
- ECR application repository with immutable tags, scan-on-push and lifecycle retention
- EKS control plane running Kubernetes 1.37
- Managed node group using two t3.medium nodes by default in private subnets
- EKS API public endpoint restricted to the CIDRs supplied in terraform.tfvars; private endpoint enabled
- EKS control-plane logs sent to CloudWatch Logs with seven-day retention

## Configure your EKS API access CIDR

The cluster API endpoint is public and private. For safety, Terraform requires an explicit allow-list. Find your current public IPv4 address using a browser or your trusted network tool, then use that address with /32.

Create a local file named terraform.tfvars in this directory (it is ignored by Git):

```hcl
cluster_endpoint_public_access_cidrs = ["YOUR_PUBLIC_IPV4/32"]
```

Replace the placeholder with your real address. The documentation-only sample 198.51.100.25/32 will not allow your computer unless that is actually your public IP.

If your internet provider changes your public IP, update this value and apply the Terraform change.

## Run

From this directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan. It should add an EKS control plane, managed node group and CloudWatch log group, and add the AmazonEC2ContainerRegistryPullOnly policy attachment for the worker role. It should not replace the existing VPC, NAT Gateway, IAM roles or ECR repository.

Apply only after reviewing:

```bash
terraform apply
```

The EKS cluster and managed node group can take several minutes to become ACTIVE/ready. Check Terraform outputs after apply.

## Cost and availability notes

- EKS cluster management, EC2 worker nodes, NAT Gateway, CloudWatch Logs and storage incur charges.
- The learning node group defaults to two t3.medium on-demand nodes. You can set desired_size to one for a lower-cost lab, but two nodes are better for observing scheduling and availability.
- One NAT Gateway is not highly available across both Availability Zones.
- Public EKS API access is limited to your IP CIDR. Keep this list narrow and update it when your public IP changes.

## IAM note

The initial node role attaches VPC CNI permissions for learning simplicity. AWS recommends assigning VPC CNI permissions to a separate role associated with the aws-node service account for a more secure production configuration.

Do not commit Terraform state, terraform.tfvars, credentials or secret values.
