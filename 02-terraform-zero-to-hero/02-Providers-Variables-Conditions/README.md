# Day-02: Providers, Variables, Conditions & VPC with EC2

## Learning Objective
Work with multiple AWS providers/regions, use variables and conditional expressions, and provision a VPC with EC2 instances behind an Application Load Balancer.

## Source
Based on [Terraform Zero to Hero - Day 2](https://youtu.be/w-iMDg5fh20) by Abhishek Veeramalla.

## Providers

A provider in Terraform is a plugin that enables interaction with an API. This includes cloud providers, SaaS providers, and other APIs. The providers are specified in the Terraform configuration code. They tell Terraform which services it needs to interact with.

For example, if you want to use Terraform to create a virtual machine on AWS, you would need to use the `aws` provider. The `aws` provider provides a set of resources that Terraform can use to create, manage, and destroy virtual machines on AWS.

```hcl
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami = "ami-0123456789abcdef0" # Change the AMI 
  instance_type = "t2.micro"
}
```

Here are some other examples of providers:

- `azurerm` — for Azure
- `google` — for Google Cloud Platform
- `kubernetes` — for Kubernetes
- `openstack` — for OpenStack
- `vsphere` — for VMware vSphere

### Different ways to configure providers

#### In the root module

This is the most common way to configure providers. The provider configuration block is placed in the root module of the Terraform configuration. This makes the provider configuration available to all the resources in the configuration.

```hcl
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami = "ami-0123456789abcdef0"
  instance_type = "t2.micro"
}
```

#### In a child module

You can also configure providers in a child module. This is useful if you want to reuse the same provider configuration in multiple resources.

#### In the required_providers block

You can configure providers in the `required_providers` block to make sure a specific provider version is used.

```hcl
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
```

## Variables

Input and output variables in Terraform are essential for parameterizing and sharing values within your Terraform configurations and modules.

### Input Variables

Input variables are used to parameterize your Terraform configurations. They allow you to pass values into your modules or configurations from the outside.

```hcl
variable "example_var" {
  description = "An example input variable"
  type        = string
  default     = "default_value"
}
```

You reference the input variable using `var.example_var`.

### Output Variables

Output variables allow you to expose values from your module or configuration, making them available for use in other parts of your Terraform setup.

```hcl
output "example_output" {
  description = "An example output variable"
  value       = resource.example_resource.example.id
}
```

## Conditional Expressions

Conditional expressions in Terraform are used to define conditional logic within your configurations.

The syntax for a conditional expression in Terraform is:

```hcl
condition ? true_val : false_val
```

### Conditional Resource Creation Example

```hcl
resource "aws_instance" "example" {
  count = var.create_instance ? 1 : 0

  ami           = "ami-XXXXXXXXXXXXXXXXX"
  instance_type = "t2.micro"
}
```

### Conditional Variable Assignment Example

```hcl
variable "environment" {
  description = "Environment type"
  type        = string
  default     = "development"
}

resource "aws_security_group" "example" {
  name        = "example-sg"
  description = "Example security group"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.environment == "production" ? ["10.0.1.0/24"] : ["10.0.2.0/24"]
  }
}
```

## Hands-On Code

All code for this day lives in `02-Providers-Variables-Conditions/`.

### Files

| File | Purpose |
|------|---------|
| `provider.tf` | Terraform required_providers + AWS provider block |
| `variables.tf` | Input variables (e.g., VPC CIDR) |
| `main.tf` | VPC, subnets, IGW, route tables, security group, S3 bucket, EC2 instances, ALB |
| `userdata.sh` | User data script for webserver1 |
| `userdata1.sh` | User data script for webserver2 |

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 first
2. Have AWS credentials configured

### Execute
```bash
cd 02-Providers-Variables-Conditions
terraform init
terraform plan
terraform apply
terraform destroy  # clean up when done
```

### What You'll Learn
- `required_providers` and provider version pinning
- Input variables with defaults
- VPC, public subnets, internet gateway, route tables
- Security groups (HTTP port 80, SSH port 22)
- EC2 instances with user_data
- Application Load Balancer with target group and listener
- S3 bucket creation

### Validation
```bash
terraform fmt -check
terraform validate
```

### Notes
- The S3 bucket name `abhisheksterraform2023project` must be globally unique — change it before applying.
- Replace AMI IDs (`ami-0261755bbcb8c4a84`) with ones valid for your region.

## Previous Step

Return to [Day-01 Getting Started](../01-Getting-Started-with-Terraform/README.md) to review core Terraform workflow.

## Next Step

Proceed to [Day-03 Terraform Modules](../03-Terraform-Modules/README.md) to learn about Terraform modules.
