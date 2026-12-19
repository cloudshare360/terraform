# Day-04: Remote Backend & State Locking

## Learning Objective
Store Terraform state remotely in an S3 bucket and enable state locking with DynamoDB to prevent concurrent writes.

## Source
Based on [Terraform Zero to Hero - Day 4](https://youtu.be/UhNpn7lVRBY) by Abhishek Veeramalla.

## Terraform State File

Terraform is an Infrastructure as Code (IaC) tool used to define and provision infrastructure resources. The Terraform state file is a crucial component of Terraform that helps it keep track of the resources it manages and their current state. This file, often named `terraform.tfstate`, is a JSON or HCL (HashiCorp Configuration Language) formatted file that contains important information about the infrastructure's current state, such as resource attributes, dependencies, and metadata.

### Advantages of Terraform State File

1. **Resource Tracking** — The state file keeps track of all the resources managed by Terraform, including their attributes and dependencies. This ensures that Terraform can accurately update or destroy resources when necessary.
2. **Concurrency Control** — Terraform uses the state file to lock resources, preventing multiple users or processes from modifying the same resource simultaneously. This helps avoid conflicts and ensures data consistency.
3. **Plan Calculation** — Terraform uses the state file to calculate and display the difference between the desired configuration (defined in your Terraform code) and the current infrastructure state.
4. **Resource Metadata** — The state file stores metadata about each resource, such as unique identifiers, which is crucial for managing resources and understanding their relationships.

### Disadvantages of Storing Terraform State in Version Control Systems (VCS)

1. **Security Risks** — Sensitive information, such as API keys or passwords, may be stored in the state file if it's committed to a VCS. This poses a security risk because VCS repositories are often shared among team members.
2. **Versioning Complexity** — Managing state files in VCS can lead to complex versioning issues, especially when multiple team members are working on the same infrastructure.

### Overcoming Disadvantages with Remote Backends (e.g., S3)

A remote backend stores the Terraform state file outside of your local file system and version control. Using S3 as a remote backend is a popular choice due to its reliability and scalability.

#### Create an S3 Bucket

Create an S3 bucket in your AWS account to store the Terraform state. Ensure that the appropriate IAM permissions are set up.

#### Configure Remote Backend in Terraform

```hcl
terraform {
  backend "s3" {
    bucket         = "your-terraform-state-bucket"
    key            = "path/to/your/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "your-dynamodb-table"
  }
}
```

Replace `"your-terraform-state-bucket"` and `"path/to/your/terraform.tfstate"` with your S3 bucket and desired state file path.

#### DynamoDB Table for State Locking

To enable state locking, create a DynamoDB table and provide its name in the `dynamodb_table` field. This prevents concurrent access issues when multiple users or processes run Terraform.

```sh
aws dynamodb create-table --table-name your-dynamodb-table --attribute-definitions AttributeName=LockID,AttributeType=S --key-schema AttributeName=LockID,KeyType=HASH --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5
```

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
