# Day-01: Getting Started with Terraform

## Learning Objective

Understand Infrastructure as Code (IaC), the Terraform lifecycle, and provision your first EC2 instance on AWS.

## Source

Based on [Terraform Zero to Hero - Day 1](https://youtu.be/fgp-t5SqQmM) by Abhishek Veeramalla.

## Hands-On Code

All code for this day lives in `01-Getting-Started-with-Terraform/`.

### `main.tf`

```hcl
provider "aws" {
    region = "us-east-1"  # Set your desired AWS region
}

resource "aws_instance" "example" {
    ami           = "ami-0c55b159cbfafe1f0"  # Specify an appropriate AMI ID
    instance_type = "t2.micro"
}
```

## Step-by-Step Instructions

### Prerequisites

1. Install Terraform (see `devcontainer` setup or [download](https://developer.hashicorp.com/terraform/downloads))
2. Configure AWS credentials:
   ```bash
   aws configure
   ```
3. Choose a valid AMI ID for your region (the example uses `ami-0c55b159cbfafe1f0` for us-east-1)

### Execute

```bash
cd 01-Getting-Started-with-Terraform
terraform init
terraform plan
terraform apply
terraform destroy  # clean up when done
```

### What You'll Learn

- Writing a `provider "aws"` block
- Declaring an `aws_instance` resource
- The four core Terraform commands: `init`, `plan`, `apply`, `destroy`
- How `terraform.tfstate` tracks your infrastructure

### Validation

```bash
terraform fmt -check
terraform validate
```

### Clean Up / Destroy

To destroy all resources created by this configuration and avoid AWS charges:

```bash
cd 01-Getting-Started-with-Terraform
terraform destroy -auto-approve
```

This terminates the EC2 instance and removes it from Terraform state. Always run `terraform destroy` after testing to avoid incurring AWS bills for running EC2 instances.

> **Note:** `terraform destroy` only removes resources tracked in Terraform state. If you created resources manually in the AWS Console, delete those separately.

## Next Step

Proceed to [Day-02 Providers Variables Conditions](../02-Providers-Variables-Conditions/README.md) to learn about providers, variables, and conditions.
