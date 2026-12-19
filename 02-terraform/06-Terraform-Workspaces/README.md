# Day-06: Terraform Workspaces

## Learning Objective
Use Terraform workspaces to manage multiple environments (dev, stage, prod) with isolated state from a single codebase.

## Source
Based on [Terraform Zero to Hero - Day 6](https://youtu.be/5NJfIsMldA8) by Abhishek Veeramalla.

## Hands-On Code
All code for this day lives in `06-Terraform-Workspaces/`.

### Files
| File | Purpose |
|------|---------|
| `main.tf` | AWS provider, variables, EC2 module call with workspace-aware instance type |
| `terraform.tfvars` | Default AMI value |
| `modules/ec2_instance/main.tf` | Module: EC2 instance with provider block |

### `main.tf`
```hcl
provider "aws" {
  region = "us-east-1"
}

variable "ami" {
  description = "value"
}

variable "instance_type" {
  description = "value"
  type = map(string)

  default = {
    "dev" = "t2.micro"
    "stage" = "t2.medium"
    "prod" = "t2.xlarge"
  }
}

module "ec2_instance" {
  source = "./modules/ec2_instance"
  ami = var.ami
  instance_type = lookup(var.instance_type, terraform.workspace, "t2.micro")
}
```

### `terraform.tfvars`
```hcl
ami = "ami-053b0d53c279acc90"
```

### `modules/ec2_instance/main.tf`
```hcl
provider "aws" {
    region = "us-east-1"
}

variable "ami" {
  description = "This is AMI for the instance"
}

variable "instance_type" {
  description = "This is the instance type, for example: t2.micro"
}

resource "aws_instance" "example" {
    ami = var.ami
    instance_type = var.instance_type
}
```

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 through Day-05 first
2. Replace the AMI ID in `terraform.tfvars` with one valid for your region

### Execute
```bash
cd 06-Terraform-Workspaces

# List workspaces
terraform workspace list

# Create and use dev workspace
terraform workspace new dev
terraform workspace select dev
terraform init
terraform apply

# Create and use prod workspace
terraform workspace new prod
terraform workspace select prod
terraform apply

# Show current workspace
terraform workspace show

# Switch back to default
terraform workspace select default
terraform destroy  # clean up each workspace when done
```

### What You'll Learn
- `terraform workspace new <name>` — create isolated state environments
- `terraform workspace select <name>` — switch between workspaces
- `terraform workspace show` — display current workspace
- `terraform.workspace` interpolation — reference current workspace in config
- `lookup()` function — map workspace names to instance types (dev=t2.micro, stage=t2.medium, prod=t2.xlarge)
- Each workspace maintains its own `.terraform/terraform.tfstate`

### Validation
```bash
terraform fmt -check
terraform validate
```

### Important Notes
- Workspaces are NOT for separating teams — use separate directories/state buckets for that
- Workspaces are ideal for dev/stage/prod of the same application
- Backend configuration (remote state) interacts with workspaces — each workspace gets a separate state key

### Clean Up / Destroy

To destroy resources in the current workspace:

```bash
terraform destroy -auto-approve
```

To clean up all workspaces, repeat for each workspace:

```bash
terraform workspace select dev
terraform destroy -auto-approve

terraform workspace select prod
terraform destroy -auto-approve

terraform workspace select default
terraform destroy -auto-approve
```

With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.

## Previous Step

Return to [Day-05 Real-Time Task Provisioners](../05-VPC-EC2-Provisioners/README.md) to review Terraform provisioners.

## Next Step

Proceed to [Day-07 HashiCorp Vault](../07-HashiCorp-Vault-Integration/README.md) to learn about HashiCorp Vault integration with Terraform.
