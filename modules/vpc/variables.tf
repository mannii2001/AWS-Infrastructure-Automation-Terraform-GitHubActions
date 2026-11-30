variable "vpc_cidr" {
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC (e.g., 10.0.0.0/16)"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for the public subnets"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_cidrs) >= 1
    error_message = "You must provide at least 1 public subnet CIDR block."
  }
}

variable "availability_zones" {
  description = "List of two AWS Availability Zones corresponding to the subnets"
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) >= 1
    error_message = "You must provide at least 1 Availability Zone."
  }
}

variable "vpc_name" {
  description = "Name tag prefix for the VPC and its networking resources"
  type        = string
}
