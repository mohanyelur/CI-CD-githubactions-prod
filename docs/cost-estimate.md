# Cost estimate and teardown

Do not provision the environment until you have checked current AWS pricing for your selected Region and expected runtime.

## Resources to include
- EKS cluster management
- EC2 worker nodes and attached EBS volumes
- NAT Gateway hourly and data processing charges
- Application Load Balancer, if added
- ECR image storage
- CloudWatch logs and metrics
- Data transfer
- Additional EC2 hosts for Ansible or self-hosted runners

Use the AWS Pricing Calculator and record the Region, resource size/count, hours per day, days per month, data-transfer assumptions, estimated total, currency and estimate date.

## Cost controls
- Create an AWS Budget and billing alerts before deployment.
- Use suitable development node sizes.
- Keep the cluster running only when needed.
- Apply an ECR lifecycle policy.
- Avoid public LoadBalancer Services for internal dashboards.
- Remove unused NAT Gateways, load balancers, EBS volumes and snapshots after the lab.

## Teardown checklist
1. Disable CI jobs that can recreate resources.
2. Remove Argo CD Applications and platform releases as appropriate.
3. Remove Kubernetes Services that provision cloud load balancers.
4. Confirm Terraform manages the infrastructure being destroyed.
5. Back up and retain Terraform state until cleanup is verified.
6. Run terraform destroy for the correct environment after reviewing the plan.
7. Check AWS for leftover resources.
8. Delete the Terraform state bucket only as a separate, deliberate final action if it is no longer needed.
