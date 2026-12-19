# Day-02 Providers Variables Conditions

Multi-provider aliases and conditional logic example on the Floci AWS emulator.

## Resources Created

- `aws_security_group.ssh_sg` — Security group with conditional ingress CIDR based on environment (dev/prod)

## Prerequisites

- Floci emulator running on `localhost:4566`
- Terraform >= 1.0

## Usage

```bash
cd Day-02-Providers-Variables-Conditions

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

- `security_group_id` — ID of the security group
- `effective_cidr` — CIDR block applied based on environment

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This removes the security group and cleans up Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.
