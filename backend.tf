terraform {
  backend "s3" {
    bucket       = "terraform-backend-s3-dev2026"
    key          = "project/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
