terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                  = var.aws_region
  skip_credentials_validation = true
  skip_region_validation    = true

  endpoints {
    ec2 = var.aws_endpoint_url
  }
}

variable "aws_region" {
  description = "AWS region (Floci emulator)"
  type        = string
  default     = "us-east-1"
}

variable "aws_endpoint_url" {
  description = "Floci emulator endpoint URL"
  type        = string
  default     = "http://localhost:4566"
}

variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "subnet_id" {
  description = "Subnet ID for the EC2 instance"
  type        = string
  default     = "subnet-0123456789abcdef0"
}

module "ec2_instance" {
  source           = "./modules/ec2_instance"
  environment      = var.environment
  instance_type    = var.instance_type
  ami_id           = var.ami_id
  subnet_id        = var.subnet_id
  aws_region       = var.aws_region
  aws_endpoint_url = var.aws_endpoint_url
}

output "instance_id" {
  description = "ID of the EC2 instance provisioned via module"
  value       = module.ec2_instance.instance_id
}

output "private_ip" {
  description = "Private IP of the EC2 instance provisioned via module"
  value       = module.ec2_instance.private_ip
}
