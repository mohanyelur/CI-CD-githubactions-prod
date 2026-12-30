# HashiCorp Vault

Purpose: centrally store application secrets and control access to them.

Learning implementation:
1. Install Vault in a dedicated namespace.
2. Configure persistent storage and TLS.
3. Initialize and unseal it using a documented secure procedure, or configure an appropriate auto-unseal design.
4. Enable the KV secrets engine.
5. Configure Kubernetes authentication.
6. Create a policy that grants read access only to the required application secret path.
7. Bind the Vault role to the specific Kubernetes ServiceAccount used by ESO.

Never place the Vault root token in Git, CI logs or application manifests. A single-replica development install is not a production HA design.
