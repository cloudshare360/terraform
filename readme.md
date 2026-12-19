# Terraform with Floci AWS Emulator

Terraform examples targeting the Floci AWS emulator (localhost:4566), organized by Day 01-08.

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

```
03-terraform-with-aws-emulator-floci/
  Day-01-Getting-Started/main.tf              — Single EC2 instance
  Day-02-Providers-Variables-Conditions/main.tf  — Multi-provider aliases, conditionals
  Day-03-Terraform-Modules/
    main.tf                                   — Reusable module with aliased provider
    modules/ec2_instance/
      main.tf, provider.tf, outputs.tf
  Day-04-Remote-Backend-State-Locking/main.tf   — S3 backend + DynamoDB locking
  Day-05-VPC-EC2-Provisioners/
    main.tf                                   — VPC, subnet, IGW, route table, SG, EC2
    scripts/hello.sh
  Day-06-Terraform-Workspaces/
    main.tf, variables.tf                     — Workspace-based isolation
  Day-07-HashiCorp-Vault-Integration/main.tf  — Vault KV secret + EC2 tag
  Day-08-Import-Drift-Detection/main.tf       — Import block + drift detection
```

## Prerequisites

- Terraform >= 1.0
- Floci AWS emulator running on `localhost:4566` (or `floci:4566` inside devcontainer)
- AWS credentials: `test/test` (Floci does not validate credentials)

## Devcontainer

The `01-devcontainer/` directory includes a Floci service on port 4566:

- `01-devcontainer/Dockerfile` — Installs floci CLI + Terraform
- `01-devcontainer/docker-compose.yml` — `floci` service on port 4566, `dev` service depends on it
- `01-devcontainer/post-create.sh` — Verifies floci installation

Environment variables set in devcontainer:
- `AWS_ENDPOINT_URL=http://floci:4566`
- `AWS_ACCESS_KEY_ID=test`
- `AWS_SECRET_ACCESS_KEY=test`
- `AWS_DEFAULT_REGION=us-east-1`

## Key Conventions

- All providers target Floci emulator: `endpoints { ec2 = var.aws_endpoint_url }` (+ s3, iam, etc. where applicable)
- Credentials: `skip_credentials_validation = true`, `skip_region_validation = true`
- Default region: `us-east-1`, default endpoint: `http://localhost:4566`
- Provider version: `~> 5.0` (aws), `~> 4.0` (vault)
- Terraform version: `>= 1.0`

## Common Commands

```bash
terraform init          # Initialize (provider download)
terraform validate      # Validate configuration syntax
terraform plan          # Plan changes
terraform apply         # Apply changes
terraform destroy       # Destroy resources
terraform workspace new <name>   # Create new workspace (Day-06)
terraform workspace select <name>  # Select workspace (Day-06)
terraform import <resource> <id>   # Import existing resource (Day-08)
```

## Running the Examples

```bash
cd 03-terraform-with-aws-emulator-floci/Day-01-Getting-Started
terraform init
terraform plan
terraform apply
```

## Known Issues / Constraints

- Day-05 provisioners (file/remote-exec/local-exec) require SSH/connectivity — may not work against Floci emulator without a running SSH target
- Day-04 S3 backend requires unique bucket name and DynamoDB table; backend endpoints are commented out for Floci
- Day-07 Vault secret access `data["foo"]` errors if key missing — use defensive lookup

## Resources

- Terraform Zero to Hero course: https://gale.udemy.com/course/terraform-for-the-absolute-beginners/learn/lecture/27877152#overview
- Terraform Associate study guide: https://github.com/cloudshare360/terraform-for-the-absolute-beginners-udemy/blob/main/Terraform-Associate-1.pdf
- Terraform in AWS from Basics to Guru (Coursera): https://www.coursera.org/specializations/pearson-terraform-in-aws-from-basics-to-guru
- Dave Prowse Terraform course: https://github.com/daveprowse/tac-course
