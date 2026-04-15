variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "env_name" {
  description = "Environment Name"
  type        = string
}

variable "region" {
  default = "ap-south-1"
}
