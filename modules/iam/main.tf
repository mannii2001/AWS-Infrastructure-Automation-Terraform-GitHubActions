# Creating IAM Role with EC2 AssumeRole Trust Policy
resource "aws_iam_role" "ec2_role" {
  name = "${var.role_name_prefix}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# Creating Least-Privilege Policy scoped to the specific S3 bucket
resource "aws_iam_policy" "s3_access" {
  name        = "${var.role_name_prefix}-s3-least-privilege"
  description = "Allows EC2 read/write access strictly to the project S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = [var.s3_bucket_arn]
      },
      {
        Effect   = "Allow"
        Action   = ["s3:GetObject", "s3:PutObject"]
        Resource = ["${var.s3_bucket_arn}/*"]
      }
    ]
  })
}

# Attaching newly created Policy to Role
resource "aws_iam_role_policy_attachment" "s3_attach" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.s3_access.arn
}

# Creating Instance Profile for EC2 attachment
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.role_name_prefix}-ec2-profile"
  role = aws_iam_role.ec2_role.name
}
