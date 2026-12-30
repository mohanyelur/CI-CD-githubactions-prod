output "vpc_id" {
  description = "ID of the project VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of public subnets."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of private subnets."
  value       = aws_subnet.private[*].id
}

output "availability_zones" {
  description = "Availability Zones used by the VPC."
  value       = local.azs
}

output "nat_gateway_public_ip" {
  description = "Public IP of the single NAT Gateway, or null if NAT is disabled."
  value       = var.enable_nat_gateway ? aws_eip.nat[0].public_ip : null
}

output "ecr_repository_name" {
  description = "Name of the application's ECR repository."
  value       = aws_ecr_repository.app.name
}

output "ecr_repository_url" {
  description = "URL used to tag and push application images."
  value       = aws_ecr_repository.app.repository_url
}

output "eks_cluster_role_arn" {
  description = "IAM role ARN for the EKS control plane."
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_node_role_arn" {
  description = "IAM role ARN for EKS managed worker nodes."
  value       = aws_iam_role.eks_nodes.arn
}
