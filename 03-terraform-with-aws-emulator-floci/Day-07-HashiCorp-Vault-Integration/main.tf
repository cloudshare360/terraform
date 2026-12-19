terraform {
  required_version = ">= 1.0"

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Vault provider - configure to point at your Vault instance
provider "vault" {
  address = var.vault_address
  token   = var.vault_token
}

# AWS provider targeting Floci emulator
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

variable "vault_address" {
  description = "Vault server address"
  type        = string
  default     = "http://127.0.0.1:8200"
}

variable "vault_token" {
  description = "Vault authentication token"
  type        = string
  sensitive   = true
}

variable "vault_mount" {
  description = "Vault KV mount point"
  type        = string
  default     = "secret"
}

variable "vault_secret_name" {
  description = "Name of the Vault KV secret"
  type        = string
  default     = "day-07-app-config"
}

data "vault_kv_secret_v2" "app_config" {
  mount = var.vault_mount
  name  = var.vault_secret_name
}

resource "aws_instance" "my_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "day-07-vault-instance"
    Secret = try(data.vault_kv_secret_v2.app_config.data["foo"], "default-secret")
  }
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

output "instance_id" {
  description = "ID of the EC2 instance with Vault secret tag"
  value       = aws_instance.my_instance.id
}

output "vault_secret_data" {
  description = "Secret data retrieved from Vault"
  value       = data.vault_kv_secret_v2.app_config.data
  sensitive   = true
}
