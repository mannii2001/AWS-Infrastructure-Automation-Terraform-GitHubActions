variable "instance_name" {
  description = "Name tag prefix for the EC2 instance, Security Group, and Elastic IP"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the Security Group will be created"
  type        = string
}

variable "subnet_id" {
  description = "Public Subnet ID where the EC2 instance will be launched"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type (e.g., t3.micro)"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "key_name" {
  description = "Existing AWS EC2 Key Pair name for SSH access"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into the instance)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "iam_instance_profile" {
  description = "Name of the IAM Instance Profile to attach to the EC2 instance"
  type        = string
}
