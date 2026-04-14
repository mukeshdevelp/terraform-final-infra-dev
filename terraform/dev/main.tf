provider "aws" {
  region = var.region
}


# Generate Private Key Locally

resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}


# Create AWS Key Pair using Public Key

resource "aws_key_pair" "dev_key" {
  key_name   = "${var.env}-${var.application}-key"
  public_key = tls_private_key.ssh_key.public_key_openssh

  tags = {
    Name        = "${var.env}-${var.application}-key"
    Application = var.application
    Owner       = var.owner
    Environment = var.env
    CostCenter  = var.cost_center
  }
}

# Save Private Key Locally

resource "local_file" "private_key_pem" {
  content  = tls_private_key.ssh_key.private_key_pem
  filename = "${path.module}/${var.env}-${var.application}-key.pem"
  file_permission = "0400"
}