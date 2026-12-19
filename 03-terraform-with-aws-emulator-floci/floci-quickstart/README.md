# Floci Quickstart - Hands-on Terraform with AWS Emulator

This folder contains a hands-on Terraform example targeting the Floci AWS emulator (localhost:4566).

## What is Floci?

Floci is a free, MIT-licensed AWS emulator that runs 138 AWS services on localhost:4566. It's a drop-in replacement for LocalStack with no auth token, no account, and no bill.

Key capabilities:
- EC2 instances run as real Docker containers with SSH key injection, UserData execution, and IMDS
- S3, DynamoDB, Lambda, RDS, ECS, EKS, OpenSearch, MSK, and 130+ more services
- Real IAM and SigV4 authentication

## Prerequisites

1. Install floci CLI:
   ```bash
   curl -fsSL https://floci.io/install.sh | sh
   ```

2. Start Floci:
   ```bash
   floci start
   eval $(floci env)
   ```

   This exports `AWS_ENDPOINT_URL`, `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_DEFAULT_REGION`.

## Usage

```bash
cd 03-terraform-with-aws-emulator-floci/floci-quickstart
terraform init
terraform plan
terraform apply
```

## Resources Created

- `aws_key_pair` - SSH key pair for EC2 access
- `aws_instance` - EC2 instance with user_data script (runs on real Docker container)
- `aws_s3_bucket` - S3 bucket
- `aws_dynamodb_table` - DynamoDB table with PAY_PER_REQUEST billing

## Floci Commands

```bash
floci start       # Start the emulator
floci stop        # Stop the emulator
floci status      # Check status
floci logs --follow  # View logs
floci doctor      # Run health diagnostics
floci start --persist ./data  # Start with persistent storage
floci snapshot save my-snapshot  # Save state
floci snapshot load my-snapshot  # Restore state
```

## Environment Variables

When using `eval $(floci env)`:
- `AWS_ENDPOINT_URL=http://localhost:4566`
- `AWS_ACCESS_KEY_ID=test`
- `AWS_SECRET_ACCESS_KEY=test`
- `AWS_DEFAULT_REGION=us-east-1`

## Notes

- Floci accepts any AMI ID value
- EC2 user_data scripts execute on the real Docker container
- SSH key injection works for EC2 instances
- IMDS (IMDSv1 + IMDSv2) is available for credential serving
