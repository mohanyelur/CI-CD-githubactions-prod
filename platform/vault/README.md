# HashiCorp Vault

Purpose: centrally store application secrets and control access to them.

## Prerequisites

The Vault learning deployment uses a 10 GiB encrypted gp3 Amazon EBS volume.

The EKS cluster must have:
- AWS-managed `aws-ebs-csi-driver` add-on.
- EKS Pod Identity Agent add-on.
- Dedicated EBS CSI controller IAM role via EKS Pod Identity.
- Kubernetes StorageClass named `gp3`, using `ebs.csi.aws.com`.

The Terraform-managed EBS CSI add-ons and IAM role are defined in:
`infra/environments/dev/ebs-csi.tf`.

The StorageClass manifest is:
`platform/vault/storageclass-gp3.yaml`.

After merging and applying the Terraform change, apply the StorageClass from the Linux EC2 management host:

```bash
kubectl apply -f platform/vault/storageclass-gp3.yaml
kubectl get storageclass gp3
kubectl get csidrivers
kubectl get pods -n kube-system | grep ebs-csi
```

The StorageClass uses `WaitForFirstConsumer` so EBS volume provisioning waits until Kubernetes has selected a node and Availability Zone. Its reclaim policy is `Retain` to reduce the chance that deleting a PVC automatically deletes Vault's backing EBS volume. Retained volumes may continue to incur AWS storage charges and require deliberate cleanup.

## Planned Vault learning deployment

1. Install Vault in a dedicated namespace.
2. Use a single Vault server with Integrated Storage (Raft) and a 10 GiB gp3 PVC.
3. Keep the service internal to the cluster and access the UI with port-forwarding.
4. Configure TLS and a secure unseal strategy before any production use.
5. Initialize and unseal Vault using a documented secure procedure.
6. Enable the KV secrets engine.
7. Configure Vault Kubernetes authentication.
8. Create a policy granting read access only to the required application secret path.
9. Bind the Vault role to the specific Kubernetes ServiceAccount used by External Secrets Operator.

Never place the Vault root token, unseal keys, real secret values or Terraform state in Git. A single-replica learning install is not a production HA design.
