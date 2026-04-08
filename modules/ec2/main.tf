########################
# Get latest Amazon Linux
########################

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


########################
# EC2 Instance
########################
#checkov:skip=CKV_AWS_46: No secrets in user_data
resource "aws_instance" "web" {

  ami = data.aws_ami.amazon_linux.id

  instance_type = var.instance_type

  subnet_id = var.subnet_id

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  monitoring = true

  root_block_device {
  encrypted = true
}

  ebs_optimized = true

  vpc_security_group_ids = [
    var.security_group_id
  ]

  key_name = var.key_name

  associate_public_ip_address = true

  metadata_options {
  http_endpoint = "enabled"
  http_tokens   = "required"
}

  ########################
  # Install nginx
  ########################

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install nginx1 -y
              systemctl start nginx
              systemctl enable nginx
              EOF

  tags = {
    Name = "nginx-server"
  }
}

resource "aws_iam_role" "ec2_role" {

  name = "ec2-basic-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Action = "sts:AssumeRole"

      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_instance_profile" "ec2_profile" {

  name = "ec2-profile"

  role = aws_iam_role.ec2_role.name
}
