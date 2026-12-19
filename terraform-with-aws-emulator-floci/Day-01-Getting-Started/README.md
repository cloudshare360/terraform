# Day-01 Getting Started

Single EC2 instance provisioned on the Floci AWS emulator.

## Resources Created

- `aws_instance.example` — EC2 instance (t2.micro)

## Prerequisites

- Floci emulator running on `localhost:4566`
- Terraform >= 1.0

## Usage

```bash
cd Day-01-Getting-Started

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

## Outputs

- `instance_id` — ID of the EC2 instance
- `instance_public_ip` — Public IP of the EC2 instance
- `floci_endpoint` — Floci emulator endpoint

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This terminates the EC2 instance and removes it from Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.
