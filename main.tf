provider "aws" {
  region = var.region
}

resource "aws_vpc" "my_vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name        = "VPC-${var.env_name}"
    Environment = var.env_name
    ManagedBy   = "Jenkins-MultiBranch"
  }
}

output "vpc_id" {
  value = aws_vpc.my_vpc.id
}
