module "vpc" {
  source = "./modules/vpc"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = var.availability_zones
  vpc_name            = var.vpc_name
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

module "compute" {
  source = "./modules/compute"

  instance_name = "${var.environment}-instance"
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.public_subnet_ids[0]
  instance_type = var.instance_type
  ami_id        = var.ami_id
  key_name      = var.key_name
}

output "ec2_public_ip" {
  description = "Static Elastic IP of the EC2 instance"
  value       = module.compute.elastic_ip
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.instance_id
}

module "s3" {
  source = "./modules/s3"

  bucket_name   = var.bucket_name
  force_destroy = var.bucket_force_destroy
}

output "s3_bucket_name" {
  description = "Name of the created application S3 bucket"
  value       = module.s3.bucket_name
}

output "s3_bucket_arn" {
  description = "ARN of the created application S3 bucket"
  value       = module.s3.bucket_arn
}
