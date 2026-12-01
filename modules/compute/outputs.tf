output "instance_id" {
  description = "ID of the created EC2 instance"
  value       = aws_instance.this.id
}

output "elastic_ip" {
  description = "Static public Elastic IP associated with the EC2 instance"
  value       = aws_eip.this.public_ip
}

output "security_group_id" {
  description = "ID of the created Security Group"
  value       = aws_security_group.this.id
}
