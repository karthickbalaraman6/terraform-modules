terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.100.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source        = "../../modules/vpc"
  vpc_cidr      = "10.0.0.0/16"
  subnet_cidr   = "10.0.1.0/24"
  availability_zone   = "ap-south-1"         # ap-southeast-1a
}

module "ec2" {
  source            = "../../modules/ec2"
  ami_id            = "ami-02b8269d5e85954ef"
  instance_type     = "t2.medium"
  subnet_id         = module.vpc.subnet_id
  ec2_count         = 3
}
