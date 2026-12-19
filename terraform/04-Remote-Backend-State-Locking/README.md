# Day-04: Remote Backend & State Locking

## Learning Objective
Store Terraform state remotely in an S3 bucket and enable state locking with DynamoDB to prevent concurrent writes.

## Source
Based on [Terraform Zero to Hero - Day 4](https://youtu.be/UhNpn7lVRBY) by Abhishek Veeramalla.

## Hands-On Code
All code for this day lives in `04-Remote-Backend-State-Locking/`.

### Files
| File | Purpose |
|------|---------|
| `backend.tf` | S3 backend configuration with DynamoDB locking |
| `main.tf` | AWS provider, EC2 instance, S3 bucket, DynamoDB table for locking |

### `backend.tf`
```hcl
terraform {
  backend "s3" {
    bucket         = "abhishek-s3-demo-xyz" # change this to a unique bucket name
    key            = "abhi/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock"
  }
}
```

### `main.tf`
```hcl
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "abhishek" {
  instance_type = "t2.micro"
  ami = "ami-053b0d53c279acc90" # change this
  subnet_id = "subnet-019ea91ed9b5252e7" # change this
}

resource "aws_s3_bucket" "s3_bucket" {
  bucket = "abhishek-s3-demo-xyz" # change this
}

resource "aws_dynamodb_table" "terraform_lock" {
  name           = "terraform-lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
```

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 through Day-03 first
2. Create an S3 bucket (globally unique name) and a DynamoDB table named `terraform-lock` with partition key `LockID` (type String) — OR let Terraform create them via `main.tf`

### Execute
```bash
cd 04-Remote-Backend-State-Locking
# 1. First, run without backend to create the S3 bucket and DynamoDB table
terraform init -backend=false
terraform apply

# 2. Then uncomment/configure the backend in backend.tf and re-init
terraform init
terraform plan
terraform apply
terraform destroy  # clean up when done
```

### What You'll Learn
- Remote state storage in S3
- State locking with DynamoDB to prevent concurrent `apply` runs
- `encrypt = true` for state at rest encryption
- `backend "s3"` configuration block
- Migrating from local to remote state

### Validation
```bash
terraform fmt -check
terraform validate
```

### Important Notes
- Replace `abhishek-s3-demo-xyz` with a globally unique S3 bucket name
- Replace AMI and subnet IDs with values valid for your region
- The DynamoDB table must exist before enabling locking (or create it via `aws_dynamodb_table` resource)

## Previous Step

Return to [Day-03 Terraform Modules](../03-Terraform-Modules/README.md) to review reusable infrastructure modules.

## Next Step

Proceed to [Day-05 Real-Time Task Provisioners](../05-VPC-EC2-Provisioners/README.md) to learn about Terraform provisioners.
