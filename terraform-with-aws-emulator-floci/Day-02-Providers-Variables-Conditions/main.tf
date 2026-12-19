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
  region                  = var.primary_region
  skip_credentials_validation = true
  skip_region_validation    = true
  alias                   = "primary"

  endpoints {
    ec2 = var.aws_endpoint_url
  }
}

provider "aws" {
  region                  = var.secondary_region
  skip_credentials_validation = true
  skip_region_validation    = true
  alias                   = "secondary"

  endpoints {
    ec2 = var.aws_endpoint_url
  }
}

variable "aws_region" {
  description = "Default AWS region (Floci emulator)"
  type        = string
  default     = "us-east-1"
}

variable "aws_endpoint_url" {
  description = "Floci emulator endpoint URL"
  type        = string
  default     = "http://localhost:4566"
}

variable "primary_region" {
  description = "Primary AWS region"
  type        = string
  default     = "us-east-1"
}

variable "secondary_region" {
  description = "Secondary AWS region"
  type        = string
  default     = "us-west-2"
}

variable "environment" {
  description = "Target deployment environment (dev/prod)"
  type        = string
  default     = "dev"
}

variable "prod_subnet_cidr" {
  description = "Production subnet CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}

variable "dev_subnet_cidr" {
  description = "Development subnet CIDR block"
  type        = string
  default     = "10.0.2.0/24"
}

resource "aws_security_group" "ssh_sg" {
  provider = aws.primary

  name        = "ssh-conditional-sg-${var.environment}"
  description = "Conditional SSH CIDR example for ${var.environment}"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.environment == "prod" ? var.prod_subnet_cidr : var.dev_subnet_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "ssh-conditional-sg-${var.environment}"
    Environment = var.environment
  }
}

output "security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.ssh_sg.id
}

output "effective_cidr" {
  description = "CIDR block applied based on environment"
  value       = var.environment == "prod" ? var.prod_subnet_cidr : var.dev_subnet_cidr
}
