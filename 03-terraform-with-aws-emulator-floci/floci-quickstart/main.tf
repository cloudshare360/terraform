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
    ec2            = var.aws_endpoint_url
    s3             = var.aws_endpoint_url
    iam            = var.aws_endpoint_url
    dynamodb       = var.aws_endpoint_url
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

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = "floci-key"
}

resource "aws_key_pair" "floci_key" {
  key_name   = var.key_name
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC7 floci-demo"
}

resource "aws_instance" "floci_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = aws_key_pair.floci_key.key_name

  user_data = <<-EOF
              #!/bin/bash
              echo "Hello from Floci EC2" > /tmp/floci-hello.txt
              date >> /tmp/floci-hello.txt
              EOF

  tags = {
    Name        = "floci-quickstart-instance"
    Environment = "learning"
    ManagedBy   = "terraform"
  }
}

resource "aws_s3_bucket" "floci_bucket" {
  bucket = "floci-quickstart-bucket"

  tags = {
    Name        = "floci-quickstart-bucket"
    Environment = "learning"
  }
}

resource "aws_dynamodb_table" "floci_table" {
  name           = "floci-quickstart-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name        = "floci-quickstart-table"
    Environment = "learning"
  }
}

output "instance_id" {
  description = "ID of the Floci EC2 instance"
  value       = aws_instance.floci_instance.id
}

output "instance_public_ip" {
  description = "Public IP of the Floci EC2 instance"
  value       = aws_instance.floci_instance.public_ip
}

output "key_pair_name" {
  description = "Name of the EC2 key pair"
  value       = aws_key_pair.floci_key.key_name
}

output "s3_bucket" {
  description = "S3 bucket created in Floci"
  value       = aws_s3_bucket.floci_bucket.id
}

output "dynamodb_table" {
  description = "DynamoDB table created in Floci"
  value       = aws_dynamodb_table.floci_table.id
}

output "floci_endpoint" {
  description = "Floci emulator endpoint"
  value       = var.aws_endpoint_url
}
