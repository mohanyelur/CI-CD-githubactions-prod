# External Secrets Operator

Purpose: fetch secret values from Vault and synchronize them into Kubernetes Secrets.

Configuration sequence:
1. Install the External Secrets Operator and its CRDs.
2. Create a Kubernetes ServiceAccount for the integration.
3. Configure Vault Kubernetes authentication and a least-privilege Vault policy/role.
4. Create a SecretStore that points to Vault.
5. Create an ExternalSecret that maps named Vault properties to a Kubernetes Secret.
6. Verify ExternalSecret readiness without printing secret values.

Protect Kubernetes Secrets with encryption at rest, RBAC and restricted namespace access. Ensure workloads only receive the keys they need.
