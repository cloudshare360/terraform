terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS provider to target the Floci emulator.
# Replace the S3 bucket name with a globally unique name and ensure
# the DynamoDB table exists before enabling state locking.
terraform {
  backend "s3" {
    bucket         = "replace-with-unique-tfstate-bucket"
    key            = "day-04-remote-backend/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
    # When targeting Floci, override the endpoint:
    # skip_credentials_validation = true
    # skip_region_validation    = true
    # endpoints {
    #   s3       = "http://localhost:4566"
    #   dynamodb = "http://localhost:4566"
    # }
  }
}

provider "aws" {
  region                  = var.aws_region
  skip_credentials_validation = true
  skip_region_validation    = true

  endpoints {
    ec2       = var.aws_endpoint_url
    s3        = var.aws_endpoint_url
    dynamodb  = var.aws_endpoint_url
    iam       = var.aws_endpoint_url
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

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name        = "day-04-remote-backend"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

resource "aws_s3_bucket" "tfstate_bucket" {
  bucket = "replace-with-unique-tfstate-bucket"
}

resource "aws_dynamodb_table" "terraform_lock" {
  name           = "terraform-lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

output "instance_id" {
  description = "ID of the EC2 instance with remote state"
  value       = aws_instance.example.id
}

output "s3_bucket" {
  description = "S3 bucket used for Terraform state"
  value       = aws_s3_bucket.tfstate_bucket.id
}

output "dynamodb_table" {
  description = "DynamoDB table used for state locking"
  value       = aws_dynamodb_table.terraform_lock.id
}
