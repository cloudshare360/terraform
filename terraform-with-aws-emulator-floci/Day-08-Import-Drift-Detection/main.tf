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

variable "instance_id_to_import" {
  description = "Existing EC2 instance ID to import into Terraform state"
  type        = string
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

variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "dev"
}

# Import block: tells Terraform to adopt an existing resource into state.
# Run: terraform init && terraform plan -generate-config-out=generated.tf
# Then review and apply: terraform apply
import {
  to = aws_instance.imported_example
  id = var.instance_id_to_import
}

resource "aws_instance" "imported_example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name        = "day-08-imported"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

output "instance_id" {
  description = "ID of the imported EC2 instance"
  value       = aws_instance.imported_example.id
}

output "drift_check" {
  description = "Compare imported attributes against configuration for drift detection"
  value = {
    instance_type = aws_instance.imported_example.instance_type
    subnet_id     = aws_instance.imported_example.subnet_id
  }
}
