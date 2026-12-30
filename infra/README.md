# Terraform infrastructure

This directory contains Terraform code for the AWS foundation.

Planned components:
- VPC, public/private subnets, route tables and NAT/Internet Gateway
- Security groups and VPC endpoints where useful
- EKS cluster and managed node groups
- ECR repositories
- IAM roles for EKS, workloads and GitHub Actions OIDC

Workflow:
1. Create remote state storage in a separate bootstrap step.
2. Configure the S3 backend and native lockfile support.
3. Keep reusable code in modules and environment configuration in environments/dev.
4. Run terraform fmt -recursive, terraform validate and terraform plan before apply.
5. Review the plan and AWS cost before provisioning.

Do not commit state files, real tfvars, credentials or private keys.
