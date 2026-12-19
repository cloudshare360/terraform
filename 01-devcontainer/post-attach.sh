#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:$PATH"

echo "=== Dev container attached: Terraform / CI/CD / AWS ==="
terraform version 2>/dev/null | head -1 || echo "terraform: not found"
tofu version 2>/dev/null | head -1 || echo "tofu: not found"
aws --version 2>/dev/null | head -1 || echo "aws: not found"
node --version 2>/dev/null || echo "node: not found"
java -version 2>&1 | head -1 || echo "java: not found"
echo "Workspace: $(pwd)"
echo "======================================================"
