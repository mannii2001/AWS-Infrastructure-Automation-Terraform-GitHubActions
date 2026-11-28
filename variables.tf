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
