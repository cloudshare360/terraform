# Day-01: Getting Started with Terraform (Terraform Zero to Hero)

- **Title:** Day-1 | Terraform Zero to Hero | Getting Started with Terraform
- **Instructor:** Abhishek Veeramalla
- **Channel:** Abhishek.Veeramalla
- **Source URL:** https://www.youtube.com/watch?v=fgp-t5SqQmM&list=PLdpzxOOAlwvI0O4PeKVV1-yJoX2AqIWuf&index=1
- **Published:** 2023-09-11
- **Duration:** 59m 58s
- **GitHub Repository:** https://github.com/iam-veeramalla/terraform-zero-to-hero

## 1. Video Overview
- Understand Infrastructure as Code (IaC) and why declarative tools replace manual console clicks and ad-hoc scripts.
- Compare provider-native IaC tools with Terraform's universal API-as-Code approach using HCL.
- Set up a working Terraform environment locally or in GitHub Codespaces with Dev Containers.
- Authenticate to AWS and provision a first EC2 instance while debugging realistic errors.
- Understand the four core Terraform lifecycle commands and the role of terraform.tfstate.

## 2. Core Workflow & HCL Example
```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  subnet_id     = "subnet-0123456789abcdef0"
  key_name      = "aws_login"

  tags = {
    Name = "terraform-day1-demo"
  }
}
```
