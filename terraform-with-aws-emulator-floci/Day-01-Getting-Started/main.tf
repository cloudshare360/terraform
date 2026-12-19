terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure AWS provider to target the Floci AWS emulator (localhost:4566).
# Floci uses test/test credentials and does not require credential or region validation.
provider "aws" {
  region                  = var.aws_region
  skip_credentials_validation = true
  skip_region_validation    = true

  endpoints {
    ec2            = var.aws_endpoint_url
    s3             = var.aws_endpoint_url
    iam            = var.aws_endpoint_url
    cloudwatch     = var.aws_endpoint_url
    autoscaling    = var.aws_endpoint_url
    elasticloadbalancing = var.aws_endpoint_url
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

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance (Floci accepts any value)"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "subnet_id" {
  description = "Subnet ID for the EC2 instance (Floci accepts any value)"
  type        = string
  default     = "subnet-0123456789abcdef0"
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "aws_login"
}

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name

  tags = {
    Name        = "terraform-day1-demo"
    Environment = "learning"
    ManagedBy   = "terraform"
  }
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.example.id
}

output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.example.public_ip
}

output "floci_endpoint" {
  description = "Floci emulator endpoint being targeted"
  value       = var.aws_endpoint_url
}
