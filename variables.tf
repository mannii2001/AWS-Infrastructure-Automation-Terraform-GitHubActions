variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "Default Aws region for all resources"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Environment name for tagging resources"
}

variable "vpc_cidr" {
  description = "CIDR block for the main VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the public subnets"
  type        = list(string)
}

variable "availability_zones" {
  description = "Availability zones for the public subnets"
  type        = list(string)
}

variable "vpc_name" {
  description = "Name for the VPC and its resources"
  type        = string
}
