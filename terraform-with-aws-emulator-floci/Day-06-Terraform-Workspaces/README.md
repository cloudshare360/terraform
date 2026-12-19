# Day-06 Terraform Workspaces

Workspace-based isolation example deploying an EC2 instance per workspace on the Floci AWS emulator.

## Resources Created

- `aws_instance.example` — EC2 instance tagged with the current workspace name

## Prerequisites

- Floci emulator running on `localhost:4566`
- Terraform >= 1.0

## Usage

```bash
cd Day-06-Terraform-Workspaces

# Set Floci environment variables
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
export AWS_ENDPOINT_URL=http://localhost:4566

# Initialize
terraform init

# Create and use workspaces
terraform workspace new dev
terraform workspace select dev
terraform apply -auto-approve

terraform workspace new prod
terraform workspace select prod
terraform apply -auto-approve

# Show current workspace
terraform workspace show
```

## Outputs

- `instance_id` — ID of the EC2 instance in current workspace
- `workspace` — Current Terraform workspace

## Clean Up / Destroy

To destroy resources in the current workspace:

```bash
terraform destroy -auto-approve
```

To clean up all workspaces, repeat for each workspace:

```bash
terraform workspace select dev
terraform destroy -auto-approve

terraform workspace select prod
terraform destroy -auto-approve

terraform workspace select default
terraform destroy -auto-approve
```

With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.
