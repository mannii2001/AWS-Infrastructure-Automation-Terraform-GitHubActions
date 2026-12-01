
output "instance_profile_name" {
  description = "Name of the IAM Instance Profile to attach to EC2"
  value       = aws_iam_instance_profile.ec2_profile.name
}

output "iam_role_arn" {
  description = "ARN of the created IAM Role"
  value       = aws_iam_role.ec2_role.arn
}
