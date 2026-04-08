########################
# VPC
########################

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "main-vpc"
  }
}

########################
# Public Subnet
########################

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main.id

  cidr_block = var.public_subnet_cidr

  map_public_ip_on_launch = true

  availability_zone = "ap-southeast-1a"

  tags = {
    Name = "public-subnet"
  }
}

########################
# Private Subnet
########################

resource "aws_subnet" "private" {
  vpc_id = aws_vpc.main.id

  cidr_block = var.private_subnet_cidr

  availability_zone = "ap-southeast-1b"

  tags = {
    Name = "private-subnet"
  }
}

########################
# Internet Gateway
########################

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-igw"
  }
}

########################
# Route Table
########################

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}

########################
# Route Table Association
########################

resource "aws_route_table_association" "public" {
  subnet_id = aws_subnet.public.id

  route_table_id = aws_route_table.public.id
}

########################
# Security Group
########################

resource "aws_security_group" "web_sg" {

  name        = "web-sg"
  description = "Allow HTTP and SSH"

  vpc_id = aws_vpc.main.id

  ingress {

    description = "Allow SSH"

    from_port = 22
    to_port   = 22

    protocol = "tcp"

    cidr_blocks = ["203.205.51.37/32"]
  }

  ingress {

    description = "Allow HTTP"

    from_port = 80
    to_port   = 80

    protocol = "tcp"

    cidr_blocks = ["203.205.51.37/32"]
  }

  egress {

    description = "Allow outbound HTTP"

    from_port = 80
    to_port   = 80

    protocol = "tcp"

    cidr_blocks = ["203.205.51.37/32"]
  }

  tags = {
    Name = "web-security-group"
  }
}

resource "aws_default_security_group" "default" {

  vpc_id = aws_vpc.main.id

  ingress = []

  egress = []

}
