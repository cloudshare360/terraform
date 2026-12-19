# Terraform Workspace Context

## Project Sequence (Learning Order)

| Index | Folder | Description |
|-------|--------|-------------|
| 01 | `01-devcontainer/` | Development environment setup (Floci emulator, Terraform, tools) |
| 02 | `02-terraform-zero-to-hero/` | Terraform Zero to Hero course — Day 01 through Day 08 |
| 03 | `03-terraform-with-aws-emulator-floci/` | Hands-on Floci AWS emulator practice — Day 01 through Day 08 + floci-quickstart |
| 04 | `04-Terraform-Associate-1/` | Terraform Associate certification study guide (PDF) |
| 05 | `05-Udemy_Business_Terraform_AWS/` | Udemy Terraform for AWS course (PDF) |
| 06 | `06-Skillsoft_Percipio_Terraform_AWS/` | Skillsoft Percipio Terraform AWS course (PDF) |
| 07 | `07-Coursera_Terraform_AWS/` | Coursera Terraform in AWS course (PDF) |
| 08 | `08-LinkedIn_Learning_Terraform_AWS/` | LinkedIn Learning Terraform AWS course (PDF) |

## Project Structure

### 02-terraform-zero-to-hero/ — Terraform Zero to Hero Course

- `01-Getting-Started-with-Terraform/` — Day-01: Single EC2 instance
- `02-Providers-Variables-Conditions/` — Day-02: Multi-provider aliases, conditionals
- `03-Terraform-Modules/` — Day-03: Reusable module with aliased provider
- `04-Remote-Backend-State-Locking/` — Day-04: S3 backend + DynamoDB locking
- `05-VPC-EC2-Provisioners/` — Day-05: VPC, subnet, IGW, route table, SG, EC2
- `06-Terraform-Workspaces/` — Day-06: Workspace-based isolation
- `07-HashiCorp-Vault-Integration/` — Day-07: Vault KV secret + EC2 tag
- `08-Import-Drift-Detection/` — Day-08: Import block + drift detection

### 03-terraform-with-aws-emulator-floci/ — Floci AWS Emulator Examples

- `Day-01-Getting-Started/main.tf` — Single EC2 instance
- `Day-02-Providers-Variables-Conditions/main.tf` — Multi-provider aliases, conditionals
- `Day-03-Terraform-Modules/main.tf` + `modules/ec2_instance/` — Reusable module with aliased provider
- `Day-04-Remote-Backend-State-Locking/main.tf` — S3 backend + DynamoDB locking (S3 backend requires real AWS credentials; won't work against Floci emulator directly)
- `Day-05-VPC-EC2-Provisioners/main.tf` + `scripts/hello.sh` — VPC, subnet, IGW, route table, SG, EC2 (file/remote-exec provisioners removed; SSH not available against Floci)
- `Day-06-Terraform-Workspaces/main.tf` + `variables.tf` — Workspace-based isolation
- `Day-07-HashiCorp-Vault-Integration/main.tf` — Vault KV secret + EC2 tag (defensive Vault secret access)
- `Day-08-Import-Drift-Detection/main.tf` — Import block + drift detection
- `floci-quickstart/main.tf` + `README.md` — Hands-on Floci quickstart (EC2, S3, DynamoDB, key pair)

## Key Conventions

- All providers target Floci emulator: `endpoints { ec2 = var.aws_endpoint_url }` (+ s3, iam, etc. where applicable)
- Credentials: `skip_credentials_validation = true`, `skip_region_validation = true`
- Default region: `us-east-1`, default endpoint: `http://localhost:4566`
- Provider version: `~> 5.0` (aws), `~> 4.0` (vault)
- Terraform version: `>= 1.0`
- No comments in code (per project style)

## Common Commands

- `terraform init` — Initialize (provider download)
- `terraform validate` — Validate configuration syntax
- `terraform plan` — Plan changes
- `terraform apply` — Apply changes
- `terraform workspace new <name>` / `terraform workspace select <name>` — Day-06 workspaces
- `terraform import` / import blocks — Day-08

## Floci Devcontainer

- `01-devcontainer/Dockerfile` — Installs floci CLI
- `01-devcontainer/docker-compose.yml` — `floci` service on port 4566, `dev` service depends on it
- `01-devcontainer/post-create.sh` — Verifies floci installation
- Env: `AWS_ENDPOINT_URL=http://floci:4566`, `AWS_ACCESS_KEY_ID=test`, `AWS_SECRET_ACCESS_KEY=test`, `AWS_DEFAULT_REGION=us-east-1`

## Known Issues / Constraints

- Day-04 S3 backend requires real AWS credentials; `skip_credentials_validation` not supported by S3 backend — won't work against Floci emulator directly
- Day-05 file/remote-exec provisioners removed (require SSH); only local-exec remains for Floci compatibility
- Day-07 Vault data source requires `mount` and `name` args instead of `path`; use `try()` for defensive secret access

## Floci Quickstart

- Install: `curl -fsSL https://floci.io/install.sh | sh`
- Start: `floci start` then `eval $(floci env)`
- 138 AWS services on port 4566; EC2 runs as real Docker containers with SSH/UserData/IMDS
- Credentials: `test/test`, no auth token, no account, no bill
