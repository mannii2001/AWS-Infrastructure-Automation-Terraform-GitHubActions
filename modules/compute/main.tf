
# Security Group allowing HTTP (80), and all outbound traffic
resource "aws_security_group" "this" {
  name        = "${var.instance_name}-sg"
  description = "Security group for ${var.instance_name} EC2 instance"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.instance_name}-sg"
  }
}

# Creating EC2 Instance with User Data to install Nginx and serve a custom HTML page
resource "aws_instance" "this" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.this.id]
  key_name               = var.key_name
  iam_instance_profile   = var.iam_instance_profile

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx

              systemctl enable nginx
              systemctl start nginx

              cat > /var/www/html/index.html <<'HTML'
              <!DOCTYPE html>
              <html>
              <head>
                  <title>Terraform EC2 Deployment</title>
                  <style>
                      body {
                          background: #f1f5f9;
                          font-family: Arial, sans-serif;
                          text-align: center;
                          padding-top: 100px;
                      }
                      .box {
                          background: white;
                          padding: 30px;
                          margin: auto;
                          width: 60%;
                          border-radius: 10px;
                          box-shadow: 0 2px 10px #ccc;
                      }
                      h1 { color: #2563eb; }
                  </style>
              </head>
              <body>
                  <div class="box">
                      <h1>Terraform Deployment Successful!</h1>
                      <p>Nginx is running successfully on this EC2 instance.</p>
                      <p>Provisioned using Terraform User Data.</p>
                      <b>Status: Active</b>
                  </div>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name = "${var.instance_name}-ec2"
  }
}

# Allocating an Elastic IP for the EC2 Instance.
resource "aws_eip" "this" {
  domain = "vpc"

  tags = {
    Name = "${var.instance_name}-eip"
  }
}

# Associating the Elastic IP with the EC2 Instance
resource "aws_eip_association" "this" {
  instance_id   = aws_instance.this.id
  allocation_id = aws_eip.this.id
}
