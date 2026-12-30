# Development environment – us-east-1

This is the main Terraform root module for the development AWS environment.

## Remote backend

The backend uses the S3 bucket created by the separate bootstrap stack:

- Bucket: ci-cd-githubactions-prod-tfstate-791359099345-us-east-1
- State key: dev/terraform.tfstate
- Region: us-east-1
- Encryption: enabled
- Locking: S3 native lockfile (use_lockfile = true)

Backend configuration does not support Terraform input variables, so the bucket/key/region are written directly in backend.tf.

## Current implementation

The first infrastructure layer creates:
- One VPC (10.20.0.0/16)
- Public and private subnets in two Availability Zones
- Internet Gateway and public route table
- One NAT Gateway and private route table for outbound access from private subnets
- Kubernetes subnet discovery tags for the planned EKS cluster

The single NAT Gateway is a learning/lab cost-saving design. It is not multi-AZ highly available; for production, use one NAT Gateway per Availability Zone or evaluate VPC endpoints and other egress designs.

## Run from Git Bash

From this directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan before applying. It should show VPC networking resources only; EKS, ECR and IAM will be added in later steps.

To create the VPC after reviewing the plan:

```bash
terraform apply
```

Use Terraform outputs to verify the created VPC and subnet IDs. Do not use AWS CLI to create infrastructure.

## Important

- Do not run this stack until the bootstrap S3 bucket exists.
- Do not delete the bootstrap bucket or its local state.
- NAT Gateway, EKS, EC2, load balancer and data transfer resources can incur charges.
- Keep Terraform state and credentials out of Git.
