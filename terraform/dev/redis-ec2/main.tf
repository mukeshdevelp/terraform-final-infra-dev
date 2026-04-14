provider "aws" {
  region = var.aws_region
}

# Fetch existing VPC
data "aws_vpc" "existing_vpc" {
  filter {
    name   = "tag:Name"
    values = [var.vpc_name]
  }
}

data "aws_subnet" "middleware_subnet" {
  filter {
    name   = "tag:Name"
    values = [var.middleware_subnet]
  }
}

# EC2 Security Group — no rules
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg-otms"
  description = "Security group for OTMS EC2 instance"
  vpc_id      = data.aws_vpc.existing_vpc.id

  tags = {
    Name = "ec2-sg-otms"
  }
}

resource "aws_instance" "redis_ec2" {
  ami                    = "ami-0c02fb55956c7d316"
  instance_type          = "t3.micro"
  key_name               = var.ssh_key_name
  subnet_id              = data.aws_subnet.middleware_subnet.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  tags = {
    Name        = "redis-ec2-instance"
    Application = "OTMS"
    Owner       = "devops-team"
    Environment = "dev"
    CostCenter  = "us-east-1"
  }
}