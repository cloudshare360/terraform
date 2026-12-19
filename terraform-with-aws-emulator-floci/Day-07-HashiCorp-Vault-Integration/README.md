# Day-07 HashiCorp Vault Integration

Vault KV secret retrieval and EC2 instance tagging on the Floci AWS emulator.

## Resources Created

- `aws_instance.my_instance` — EC2 instance tagged with Vault secret value

## Prerequisites

- Floci emulator running on `localhost:4566`
- HashiCorp Vault running (default `http://127.0.0.1:8200`)
- Terraform >= 1.0
- Vault token with read access to the KV secret

## Usage

```bash
cd Day-07-HashiCorp-Vault-Integration

# Set Floci environment variables
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
export AWS_ENDPOINT_URL=http://localhost:4566

# Set Vault variables
export VAULT_ADDRESS=http://127.0.0.1:8200
export VAULT_TOKEN=<your-vault-token>

# Initialize and apply
terraform init
terraform plan
terraform apply -auto-approve
```

## Outputs

- `instance_id` — ID of the EC2 instance with Vault secret tag
- `vault_secret_data` — Secret data retrieved from Vault (sensitive)

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This terminates the EC2 instance and cleans up Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.

> **Note:** Destroying the EC2 instance does not delete the Vault secret. Manage Vault secrets separately using the Vault CLI or API.
