# AWS Terraform Infrastructure

Modular Terraform project to provision a secure AWS setup (VPC, EC2 with Elastic IP, least-privilege IAM Role, and a private S3 bucket) using native S3 state locking.

## File Structure

```text
.
├── backend.tf          # S3 remote backend with native locking
├── providers.tf        # AWS provider & default tags
├── main.tf             # Root module calling child modules
├── variable.tf         # Variable declarations
├── terraform.tfvars    # Variable values (gitignored)
└── modules/
    ├── vpc/            # VPC, IGW, 2 public subnets, route table
    ├── s3/             # Encrypted, versioned, private S3 bucket
    ├── iam/            # Least-privilege EC2 IAM role & instance profile
    └── compute/        # Security group, EC2 instance, Elastic IP


Prerequisites:

Terraform >= 1.10.0
Configured AWS CLI credentials
Pre-existing S3 bucket for remote state (set in backend.tf)
Existing AWS EC2 Key Pair
Variables (terraform.tfvars)

Create a terraform.tfvars file in the root directory and fill in your values:

aws_region           = "aws-region"
environment          = "dev"

vpc_name             = "my-app-vpc"
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
availability_zones   = ["az-1", "az-2"]

instance_type        = "t3.micro"
ami_id               = "ami-xxxxxxxxxxx"
key_name             = "your-keypair-name"
allowed_ssh_cidr     = "YOUR_PUBLIC_IP/32"

bucket_name          = "your-unique-bucket-name"
bucket_force_destroy = true


Quick Start:

git clone <YOUR_REPO_URL>
cd <YOUR_PROJECT_FOLDER>

# Update bucket name in backend.tf and create terraform.tfvars, then run:
terraform init
terraform plan
terraform apply

To destroy all resources:

terraform destroy