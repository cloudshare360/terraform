# Day-04 Remote Backend State Locking

S3 backend with DynamoDB state locking on the Floci AWS emulator.

## Resources Created

- `aws_instance.example` — EC2 instance (t2.micro)
- `aws_s3_bucket.tfstate_bucket` — S3 bucket for Terraform state
- `aws_dynamodb_table.terraform_lock` — DynamoDB table for state locking

## Prerequisites

- Floci emulator running on `localhost:4566`
- Terraform >= 1.0
- A unique S3 bucket name (update `replace-with-unique-tfstate-bucket`)

## Usage

```bash
cd Day-04-Remote-Backend-State-Locking

# Set Floci environment variables
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
export AWS_ENDPOINT_URL=http://localhost:4566

# Initialize and apply
terraform init
terraform plan
terraform apply -auto-approve
```

> **Note:** The S3 backend requires real AWS credentials and does not support `skip_credentials_validation`. It will not work against the Floci emulator directly. This configuration is intended for real AWS. The provider endpoints are configured for Floci compatibility, but the backend itself needs valid AWS credentials.

## Outputs

- `instance_id` — ID of the EC2 instance with remote state
- `s3_bucket` — S3 bucket used for Terraform state
- `dynamodb_table` — DynamoDB table used for state locking

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This terminates the EC2 instance, deletes the S3 bucket, and removes the DynamoDB table, then cleans up Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.
