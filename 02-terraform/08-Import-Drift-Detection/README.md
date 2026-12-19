# Day-08: Import & Drift Detection

## Learning Objective
Migrate existing infrastructure into Terraform management using `import` blocks and detect configuration drift between state and real-world resources.

## Source
Based on [Terraform Zero to Hero - Day 8](https://youtu.be/-4IMy5ihihiiU) by Abhishek Veeramalla.

## Hands-On Code
The original Day-8 content is a README pointing to the video. No HCL code was provided in the source repo. Below is a practical example you can follow.

### Example: Import an Existing EC2 Instance

Create `08-Import-Drift-Detection/main.tf`:

```hcl
terraform {
  required_version = ">= 1.5"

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

variable "instance_id_to_import" {
  description = "Existing EC2 instance ID to import into Terraform state"
  type        = string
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
}

variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "dev"
}

# Import block (Terraform 1.5+)
import {
  to = aws_instance.imported_example
  id = var.instance_id_to_import
}

resource "aws_instance" "imported_example" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  tags = {
    Name        = "day-08-imported"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}

output "instance_id" {
  description = "ID of the imported EC2 instance"
  value       = aws_instance.imported_example.id
}

output "drift_check" {
  description = "Compare imported attributes against configuration for drift detection"
  value = {
    instance_type = aws_instance.imported_example.instance_type
    subnet_id     = aws_instance.imported_example.subnet_id
  }
}
```

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 through Day-07 first
2. Have an existing EC2 instance in AWS that is NOT managed by Terraform
3. Know the instance ID (e.g., `i-0123456789abcdef0`)

### Execute
```bash
cd 08-Import-Drift-Detection

# Option A: Terraform 1.5+ import block
terraform init
terraform plan -var="instance_id_to_import=i-0123456789abcdef0"
terraform apply -var="instance_id_to_import=i-0123456789abcdef0"

# Option B: Legacy terraform import command (pre-1.5)
# terraform import aws_instance.imported_example i-0123456789abcdef0

# Detect drift: run plan after modifying the instance manually in AWS console
terraform plan -var="instance_id_to_import=i-0123456789abcdef0"
# Any differences shown = drift

terraform destroy  # clean up when done (this will terminate the imported instance!)
```

### What You'll Learn
- `import` block (Terraform 1.5+) — declarative resource adoption
- Legacy `terraform import` command
- Bringing existing infrastructure under Terraform state management
- Drift detection via `terraform plan` (differences between config and real infrastructure)
- The risk of `terraform destroy` on imported resources (will terminate them)

### Validation
```bash
terraform fmt -check
terraform validate
```

### Important Notes
- `terraform destroy` on imported resources WILL terminate the real EC2 instance — use with caution
- After import, run `terraform plan` to see if the real resource matches your config (drift)
- Use `terraform state show` to inspect imported state

## Previous Step

Return to [Day-07 HashiCorp Vault](../07-HashiCorp-Vault-Integration/README.md) to review Vault integration for secrets management.

## Next Step

You've completed the Zero to Hero series! You now know:
- Day-01: Core workflow (init, plan, apply, destroy)
- Day-02: Providers, variables, conditions, VPC + EC2 + ALB
- Day-03: Modules for reusable infrastructure
- Day-04: Remote backend (S3) + state locking (DynamoDB)
- Day-05: Provisioners (file, remote-exec, local-exec)
- Day-06: Workspaces for multi-environment management
- Day-07: Vault integration for secrets management
- Day-08: Import existing resources + drift detection

## Reference
Original course: [Terraform Zero to Hero by Abhishek Veeramalla](https://github.com/iam-veeramalla/terraform-zero-to-hero)
