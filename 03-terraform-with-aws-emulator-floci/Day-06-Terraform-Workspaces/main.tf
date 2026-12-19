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

variable "workspace_name" {
  description = "Terraform workspace name"
  type        = string
  default     = "default"
}

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name        = "day-06-${terraform.workspace}"
    Environment = var.environment
    Workspace   = terraform.workspace
    ManagedBy   = "terraform"
  }
}

output "instance_id" {
  description = "ID of the EC2 instance in current workspace"
  value       = aws_instance.example.id
}

output "workspace" {
  description = "Current Terraform workspace"
  value       = terraform.workspace
}
