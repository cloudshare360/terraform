terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

resource "aws_instance" "example" {
  provider = aws.floci

  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name        = "ec2-from-module"
    Environment = var.environment
    ManagedBy   = "terraform-module"
  }
}

output "instance_id" {
  description = "ID of the EC2 instance created by module"
  value       = aws_instance.example.id
}

output "private_ip" {
  description = "Private IP of the EC2 instance"
  value       = aws_instance.example.private_ip
}
