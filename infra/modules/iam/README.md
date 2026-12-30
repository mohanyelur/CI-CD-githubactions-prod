# IAM module

Create narrowly scoped roles and policies for:
- EKS cluster and worker/node identities.
- GitHub Actions OIDC role for ECR publishing and GitOps updates.
- Kubernetes workloads that need AWS APIs (prefer EKS Pod Identity or IRSA as appropriate).

For GitHub OIDC, restrict the trust policy to the exact repository and branch or protected environment. Avoid a wildcard subject where possible. Never store long-lived AWS access keys in GitHub repository files.
