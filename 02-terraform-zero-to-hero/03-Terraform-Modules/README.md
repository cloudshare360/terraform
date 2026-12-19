# Day-03: Terraform Modules

## Learning Objective
Create and consume reusable Terraform modules to provision EC2 instances with clean, parameterized interfaces.

## Source
Based on [Terraform Zero to Hero - Day 3](https://youtu.be/xBWmBPVTums) by Abhishek Veeramalla.

## Modules

The advantage of using Terraform modules in your infrastructure as code (IaC) projects lies in improved organization, reusability, and maintainability. Here are the key benefits:

1. **Modularity** — Terraform modules allow you to break down your infrastructure configuration into smaller, self-contained components. Each module handles a specific piece of functionality (e.g., an EC2 instance, a database, or a network configuration).
2. **Reusability** — With modules, you can create reusable templates for common infrastructure components instead of rewriting similar configurations for multiple projects.
3. **Simplified Collaboration** — Different team members can work on separate modules independently, then combine them to build complex infrastructure deployments.
4. **Versioning and Maintenance** — Modules can have their own versioning, making it easier to manage updates and changes without breaking existing deployments.
5. **Abstraction** — Modules can abstract away the complexity of underlying resources, allowing users to focus on high-level parameters.
6. **Testing and Validation** — Modules can be individually tested and validated before being used in multiple projects.
7. **Documentation** — Modules promote self-documentation through variables, outputs, and resource dependencies.
8. **Scalability** — As your infrastructure grows, modules provide a scalable approach to managing complexity.
9. **Security and Compliance** — Modules can encapsulate security and compliance best practices.

### Local Values and Data Sources

Simplify complex expressions using local values. Dive into data sources and learn how to fetch data from existing resources or external systems.

### Using Variables and Inputs with Modules

Explore the versatility of using variables within modules to customize their behavior.

### Leveraging Outputs from Modules

Utilize module outputs to access critical information or propagate data to your root configuration.

### Exploring Terraform Registry for Modules

Discover pre-built, community-contributed modules and learn how to incorporate them into your own configurations.

## Hands-On Code

All code for this day lives in `03-Terraform-Modules/`.

### Module Structure

```
03-Terraform-Modules/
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
cd 03-Terraform-Modules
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

Return to [Day-02 Providers Variables Conditions](../02-Providers-Variables-Conditions/README.md) to review providers, variables, and conditions.

## Next Step

Proceed to [Day-04 Remote Backend Locking](../04-Remote-Backend-State-Locking/README.md) to learn about remote backends and state locking.
