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
- EKS cluster IAM role
- EKS worker-node IAM role and required baseline policies
- ECR application repository with immutable tags, scan-on-push and lifecycle retention

## Run

From this directory:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan before apply. This step adds IAM roles/policies and ECR. It does not create the EKS cluster yet.

Apply only after reviewing the proposed resources:

```bash
terraform apply
```

Get useful resource values:

```bash
terraform output
```

## IAM note

The initial worker-node role includes the VPC CNI managed policy to keep the learning setup straightforward. A hardened production design should move those permissions to a dedicated IRSA or EKS Pod Identity role for the VPC CNI add-on. The node role has ECR pull access scoped to this project's repository, with only the authorization-token action using Resource "*".

## ECR note

Image tags are immutable. Use a commit SHA or another unique build identifier, not the mutable latest tag. The lifecycle policy retains the 20 most recent tagged images; validate retention requirements before using it for a production registry.

Do not commit Terraform state, credentials or secret values.
