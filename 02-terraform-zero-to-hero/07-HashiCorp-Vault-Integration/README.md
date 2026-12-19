# Day-07: HashiCorp Vault Integration

## Learning Objective
Integrate Terraform with HashiCorp Vault to securely inject secrets into AWS resources (e.g., EC2 tags) without hardcoding sensitive values.

## Source
Based on [Terraform Zero to Hero - Day 7](https://youtu.be/sIkRK33AY50) by Abhishek Veeramalla.

## Hands-On Code
All code for this day lives in `07-HashiCorp-Vault-Integration/`.

### `main.tf`
```hcl
provider "aws" {
  region = "us-east-1"
}

provider "vault" {
  address = "<>:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "<>"
      secret_id = "<>"
    }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "secret" // change it according to your mount
  name  = "test-secret" // change it according to your secret
}

resource "aws_instance" "my_instance" {
  ami           = "ami-053b0d53c279acc90"
  instance_type = "t2.micro"

  tags = {
    Name = "test"
    Secret = data.vault_kv_secret_v2.example.data["foo"]
  }
}
```

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 through Day-06 first
2. Have a running HashiCorp Vault server (local dev or remote)
3. Enable the KV v2 secrets engine:
   ```bash
   vault secrets enable -path=secret kv-v2
   ```
4. Store a test secret:
   ```bash
   vault kv put secret/test-secret foo="bar-value"
   ```
5. Configure AppRole authentication with `role_id` and `secret_id`
6. Replace `<>` placeholders in `main.tf` with your Vault address, role_id, and secret_id

### Execute
```bash
cd 07-HashiCorp-Vault-Integration
terraform init
terraform plan
terraform apply  # requires Vault to be reachable
terraform destroy  # clean up when done
```

### What You'll Learn
- `provider "vault"` configuration with AppRole auth
- `data "vault_kv_secret_v2"` — read secrets from Vault at plan/apply time
- Using secret data in resource attributes (e.g., EC2 tags)
- `mount` and `name` parameters for KV v2 path lookup
- Keeping secrets out of Terraform code and state

### Validation
```bash
terraform fmt -check
terraform validate
# Note: Validation passes even with <> placeholders; actual apply requires a running Vault server.
```

### Important Notes
- The `vault_kv_secret_v2` data source is deprecated in favor of the `vault_kv_secret_v2` ephemeral resource — see validation warning
- Never hardcode `role_id` or `secret_id` in version control — use environment variables or a secrets manager
- Secrets read by data sources are stored in plaintext in `terraform.tfstate`

## Previous Step

Return to [Day-06 Terraform Workspaces](../06-Terraform-Workspaces/README.md) to review Terraform workspaces.

## Next Step

Proceed to [Day-08 Import & Drift Detection](../08-Import-Drift-Detection/README.md) to learn about importing existing infrastructure and drift detection.
