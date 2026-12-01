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

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "key_name" {
  description = "AWS EC2 Key Pair name"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed for SSH"
  type        = string
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name for application storage"
  type        = string
}

variable "bucket_force_destroy" {
  description = "Whether to force destroy non-empty S3 bucket"
  type        = bool
  default     = false
}
