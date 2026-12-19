#!/usr/bin/env bash
set -euo pipefail

echo "=== Post-create setup: Terraform / CI/CD / AWS environment ==="

# Ensure PATH includes user-local bins and nvm node
export PATH="$HOME/.local/bin:$PATH"
NVM_DIR="$HOME/.nvm"
if [ -d "$NVM_DIR/versions/node" ]; then
  export PATH="$NVM_DIR/versions/node/$(ls "$NVM_DIR/versions/node" | head -1)/bin:$PATH"
fi

# Verify tool installations
echo "--- Tool versions ---"
terraform version || true
tofu version || true
aws --version || true
python3 --version || true
node --version || true
java -version 2>&1 | head -1 || true
ng version 2>/dev/null | head -1 || true
spring --version 2>/dev/null || true
kilo --version 2>/dev/null || true
claude --version 2>/dev/null || true
codex --version 2>/dev/null || true
floci --version 2>/dev/null || true

# Configure git defaults
git config --global init.defaultBranch main || true
git config --global pull.rebase false || true

# Create workspace directories for practice
mkdir -p /workspaces/terraform/02-terraform-zero-to-hero/aws/vpc
mkdir -p /workspaces/terraform/02-terraform-zero-to-hero/aws/ec2
mkdir -p /workspaces/terraform/02-terraform-zero-to-hero/aws/s3
mkdir -p /workspaces/terraform/02-terraform-zero-to-hero/aws/iam
mkdir -p /workspaces/terraform/02-terraform-zero-to-hero/aws/lambda
mkdir -p /workspaces/terraform/02-terraform-zero-to-hero/modules
mkdir -p /workspaces/terraform/cicd/gitlab
mkdir -p /workspaces/terraform/cicd/github
mkdir -p /workspaces/terraform/scripts

echo "=== Post-create setup complete ==="
