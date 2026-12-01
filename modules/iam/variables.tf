variable "role_name_prefix" {
  description = "Prefix for IAM role, policy, and instance profile names"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket that EC2 is permitted to access"
  type        = string
}
