# Development environment

This directory is the entry point for the development AWS environment.

Planned files:
- main.tf: compose VPC, EKS, ECR and IAM modules.
- providers.tf: AWS provider and region configuration.
- versions.tf: Terraform and provider constraints.
- variables.tf: environment inputs.
- outputs.tf: useful resource identifiers.
- backend.hcl.example: remote state backend values (no credentials).
- terraform.tfvars.example: non-secret example inputs.

Before applying:
1. Bootstrap the S3 state bucket.
2. Copy example files to working names and fill in your own values.
3. Review EKS version availability in the selected region.
4. Review NAT Gateway, EKS, EC2, EBS and load balancer costs.
5. Run fmt, validate and plan.
