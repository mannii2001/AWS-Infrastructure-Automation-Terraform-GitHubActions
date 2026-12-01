variable "bucket_name" {
  description = "Globally unique name for the S3 bucket"
  type        = string
}

variable "force_destroy" {
  description = "Allow Terraform to destroy the bucket even if it contains objects (useful for dev)"
  type        = bool
  default     = false
}

variable "environment" {
  description = "Environment name for tagging resources"
  type        = string
  default     = "dev"
}
