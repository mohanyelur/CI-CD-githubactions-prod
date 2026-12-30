# VPC module

Create a VPC across at least two Availability Zones for the EKS environment.

Expected outputs:
- VPC ID
- Public subnet IDs
- Private subnet IDs
- Route table IDs

Design notes:
- Put internet-facing load balancers and NAT Gateways in public subnets as required.
- Put EKS worker nodes in private subnets where appropriate.
- Add subnet tags required by the selected AWS Load Balancer integration.
- Consider VPC endpoints for private access to AWS services.
- Avoid overly broad Security Group rules.
