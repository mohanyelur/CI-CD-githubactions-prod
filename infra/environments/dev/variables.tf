variable "aws_region" {
  description = "AWS Region for the development environment."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project identifier used in resource names and tags."
  type        = string
  default     = "ci-cd-githubactions-prod"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the project VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "availability_zone_count" {
  description = "Number of Availability Zones and public/private subnet pairs."
  type        = number
  default     = 2

  validation {
    condition     = var.availability_zone_count >= 2 && var.availability_zone_count <= 3
    error_message = "Use between two and three Availability Zones for this lab."
  }
}

variable "enable_nat_gateway" {
  description = "Create one NAT Gateway for private-subnet outbound access. This is a lab cost-saving design, not multi-AZ production HA."
  type        = bool
  default     = true
}

variable "kubernetes_version" {
  description = "Amazon EKS Kubernetes version for the cluster."
  type        = string
  default     = "1.37"
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "Public IPv4 CIDR blocks allowed to reach the EKS public API endpoint. Set your own public IP with /32 in terraform.tfvars."
  type        = list(string)

  validation {
    condition     = length(var.cluster_endpoint_public_access_cidrs) > 0
    error_message = "Set at least one trusted public IP CIDR, preferably your current IPv4 address with /32."
  }
}

variable "eks_node_instance_type" {
  description = "EC2 instance type used by the EKS managed node group."
  type        = string
  default     = "t3.medium"
}

variable "eks_node_desired_size" {
  description = "Desired number of EKS worker nodes."
  type        = number
  default     = 2
}

variable "eks_node_min_size" {
  description = "Minimum number of EKS worker nodes."
  type        = number
  default     = 1
}

variable "eks_node_max_size" {
  description = "Maximum number of EKS worker nodes."
  type        = number
  default     = 3
}
