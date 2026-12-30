# GitHub Actions to AWS authentication (OIDC)

This project uses GitHub OpenID Connect (OIDC) to give a trusted GitHub Actions workflow temporary AWS credentials. No permanent AWS access key or secret key is stored in GitHub.

## Terraform resources

The development Terraform stack creates:
- IAM OIDC provider for https://token.actions.githubusercontent.com
- IAM role for GitHub Actions
- ECR push permissions scoped to the project's ECR repository

The IAM role trust policy is intentionally restricted to:
- Repository: mohanyelur/CI-CD-githubactions-prod
- Branch: main
- Audience: sts.amazonaws.com

Pull-request refs, other branches and other repositories are not trusted by this role.

## Apply the Terraform change

From `infra/environments/dev` after pulling the merged code:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan. It should add the GitHub OIDC provider, GitHub Actions role and its ECR publishing policy. It must not replace the existing VPC, EKS, node group or ECR repository.

Apply only after reviewing:

```bash
terraform apply
```

Get the role ARN:

```bash
terraform output -raw github_actions_ecr_push_role_arn
```

If the GitHub OIDC provider already exists in this AWS account, Terraform may report that the provider is already present. Do not delete it. Import the existing provider into this Terraform state using its ARN:

```bash
terraform import aws_iam_openid_connect_provider.github_actions arn:aws:iam::ACCOUNT_ID:oidc-provider/token.actions.githubusercontent.com
```

Then run `terraform plan` again and review the result.

## Configure the GitHub repository variable

Open the repository:
Settings -> Secrets and variables -> Actions -> Variables -> New repository variable.

Create:

| Variable | Value |
|---|---|
| `AWS_ROLE_TO_ASSUME` | Output of `terraform output -raw github_actions_ecr_push_role_arn` |

The role ARN is an identifier, not a secret. Do not create static AWS access-key secrets for this workflow.

The workflow will use `aws-actions/configure-aws-credentials` with `id-token: write` and `contents: write` only in its publish job. The publish job runs only for pushes or manual dispatches on `main`.

## Security notes

- The role can publish to one ECR repository; it cannot create infrastructure.
- The OIDC trust condition is restricted to this repository and the main branch.
- Keep the role policy small and review it when workflow responsibilities change.
- Protect the main branch with pull requests and required CI checks.
- The Terraform state contains IAM configuration and must remain private.
