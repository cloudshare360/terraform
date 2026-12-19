# Day-02: Providers, Variables, Conditions & VPC with EC2

## Learning Objective
Work with multiple AWS providers/regions, use variables and conditional expressions, and provision a VPC with EC2 instances behind an Application Load Balancer.

## Source
Based on [Terraform Zero to Hero - Day 2](https://youtu.be/w-iMDg5fh20) by Abhishek Veeramalla.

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
