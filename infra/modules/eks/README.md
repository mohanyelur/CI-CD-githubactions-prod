# EKS module

Create the EKS control plane and managed node groups.

Implementation checklist:
- Select a Kubernetes version supported in the chosen AWS Region.
- Use private worker subnets across at least two Availability Zones.
- Configure cluster endpoint access deliberately.
- Configure EKS access entries or IAM authentication for administrators and automation.
- Grant worker nodes only the permissions they need.
- Configure logging and encryption options appropriate to the lab.
- Verify nodes with kubectl get nodes after provisioning.

Do not put long-lived credentials in Terraform variables or state. Terraform state itself must be access-controlled.
