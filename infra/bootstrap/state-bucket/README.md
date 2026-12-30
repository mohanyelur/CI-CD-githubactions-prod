# Terraform state bucket bootstrap

This small Terraform stack creates the S3 bucket that the main development infrastructure stack will use as its remote backend.

## Why is this separate?

Terraform cannot use an S3 backend bucket before the bucket exists. Therefore, this bootstrap stack deliberately uses Terraform's default local state. The resulting local state file describes only the state bucket and must be kept safe. It is ignored by the repository .gitignore and must never be committed.

## Resources created by Terraform

- S3 bucket named from project name, AWS account ID and region
- Bucket versioning
- Server-side encryption using AES256
- S3 Block Public Access settings
- BucketOwnerEnforced object ownership
- Bucket policy denying non-TLS requests

The bucket has `prevent_destroy = true` to reduce the risk of accidental deletion.

## Run from Windows Git Bash

Open Git Bash at the repository root, then run:

```bash
cd infra/bootstrap/state-bucket

terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan. It should show one S3 bucket and its supporting configuration resources. It should not create a VPC, EC2 instance, EKS cluster or NAT Gateway.

Only after reviewing the plan, create the bucket:

```bash
terraform apply
```

Type `yes` only after confirming the plan is correct.

Print the bucket name created by Terraform:

```bash
terraform output state_bucket_name
```

## Important

- Region for this project: `us-east-1`.
- Do not run `terraform destroy` in this directory. The state bucket is protected with `prevent_destroy`.
- Keep the local bootstrap `terraform.tfstate` safe. Do not commit or email it; state can contain sensitive metadata.
- Do not use AWS CLI commands to create or configure the bucket. Terraform manages all resources in this stack.
- Once this bucket exists, the main environment can be configured with an S3 backend and native lockfile support (`use_lockfile = true`).
