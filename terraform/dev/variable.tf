variable "region" {
  default = "us-east-1"
  description = "AWS region"
}

variable "env" {
  default = "dev"

  description = "Environment name"
}

variable "application" {
  default = "dev"
  description = "Application name"
}

variable "owner" {
  default = "devops-team"
  description = "Owner name"
}

variable "cost_center" {
  default = "us-east-1"    
  description = "Cost center"
}