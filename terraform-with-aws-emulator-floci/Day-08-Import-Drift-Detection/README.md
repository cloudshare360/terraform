# Day-08 Import Drift Detection

Import an existing EC2 instance into Terraform state and detect drift on the Floci AWS emulator.

## Resources Created

- `aws_instance.imported_example` — Imported EC2 instance

## Prerequisites

- Floci emulator running on `localhost:4566`
- An existing EC2 instance ID to import
- Terraform >= 1.0

## Usage

```bash
cd Day-08-Import-Drift-Detection

# Set Floci environment variables
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
export AWS_ENDPOINT_URL=http://localhost:4566

# Initialize
terraform init

# Import an existing EC2 instance (replace <instance-id> with a real Floci instance ID)
terraform apply -auto-approve -var="instance_id_to_import=<instance-id>"

# Alternatively, use the import block:
# terraform plan -generate-config-out=generated.tf
# Review generated.tf, then: terraform apply
```

## Outputs

- `instance_id` — ID of the imported EC2 instance
- `drift_check` — Compare imported attributes against configuration for drift detection

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This terminates the imported EC2 instance and removes it from Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.

> **Note:** After `terraform destroy`, the instance is terminated. If you imported an instance that was created outside Terraform, the underlying resource is still terminated by destroy.
