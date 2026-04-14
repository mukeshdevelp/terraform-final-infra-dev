variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_name" {
  description = "Existing VPC name"
  type        = string
  default     = "Dev-VPC-OT-MS"
}

variable "ssh_key_name" {
  description = "ssh key name"
  default = "dev-employee-key"
}
variable "middleware_subnet" {
  description = "subent for middleware"
  default = "Dev-middleware-subnet-1"
  type = string
}

