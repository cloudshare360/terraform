# Day-03: Terraform Modules

## Learning Objective
Create and consume reusable Terraform modules to provision EC2 instances with clean, parameterized interfaces.

## Source
Based on [Terraform Zero to Hero - Day 3](https://youtu.be/xBWmBPVTums) by Abhishek Veeramalla.

## Hands-On Code
All code for this day lives in the `Day-03-Terraform-Modules/` folder.

### Module Structure
```
Day-03-Terraform-Modules/
├── main.tf                  # Root module: calls the ec2_instance module
└── modules/
    └── ec2_instance/
        ├── main.tf          # Module resource: aws_instance
        ├── variables.tf     # Module input variables
        └── outputs.tf       # Module output values
```

### `main.tf` (root)
```hcl
provider "aws" {
  region = "us-east-1"
}

module "ec2_instance" {
  source              = "./modules/ec2_instance"
  ami_value           = "ami-053b0d53c279acc90" # replace this
  instance_type_value = "t2.micro"
  subnet_id_value     = "subnet-019ea91ed9b5252e7" # replace this
}
```

### `modules/ec2_instance/main.tf`
```hcl
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
    ami = var.ami_value
    instance_type = var.instance_type_value
    subnet_id = var.subnet_id_value
    associate_public_ip_address = true
}
```

### `modules/ec2_instance/variables.tf`
```hcl
variable "ami_value" {
    description = "value for the ami"
}

variable "instance_type_value" {
    description = "value for instance_type"
}

variable "subnet_id_value" {
    description = "value for the subnet_id"
}
```

### `modules/ec2_instance/outputs.tf`
```hcl
output "public-ip-address" {
  value = aws_instance.example.public_ip
}
```

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 and Day-02 first
2. Replace placeholder values (AMI ID, subnet ID) with values valid for your AWS account/region

### Execute
```bash
terraform init
terraform plan
terraform apply
terraform destroy  # clean up when done
```

### What You'll Learn
- Module source paths (local `./modules/ec2_instance`)
- Passing input variables to modules
- Defining module variables with descriptions
- Module outputs (e.g., public IP address)
- Resource reuse through modules

### Validation
```bash
terraform fmt -check
terraform validate
```

## Previous Step

Return to [Day-02 Providers Variables Conditions](../Day-02-Providers-Variables-Conditions/README.md) to review providers, variables, and conditions.

## Next Step

Proceed to [Day-04 Remote Backend Locking](../Day-04-Remote-Backend-State-Locking/README.md) to learn about remote backends and state locking.
