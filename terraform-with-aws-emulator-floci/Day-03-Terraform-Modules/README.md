# Day-03 Terraform Modules

Reusable EC2 instance module with aliased provider targeting the Floci AWS emulator.

## Resources Created

- `aws_instance.example` (via module) — EC2 instance (t2.micro)

## Module Structure

- `main.tf` — Module entry point, calls `./modules/ec2_instance`
- `modules/ec2_instance/main.tf` — Module resource definition with aliased `aws.floci` provider
- `modules/ec2_instance/provider.tf` — Aliased AWS provider configuration
- `modules/ec2_instance/outputs.tf` — Module outputs

## Prerequisites

- Floci emulator running on `localhost:4566`
- Terraform >= 1.0

## Usage

```bash
cd Day-03-Terraform-Modules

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

- `instance_id` — ID of the EC2 instance provisioned via module
- `private_ip` — Private IP of the EC2 instance provisioned via module

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This terminates the EC2 instance created through the module and cleans up Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.
