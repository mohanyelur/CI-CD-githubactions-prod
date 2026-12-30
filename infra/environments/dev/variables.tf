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
