# Day-2 | Terraform Zero to Hero — Providers, Multi-Region, Multi-Cloud, Variables & Conditions

- **Channel:** Abhishek.Veeramalla
- **Video URL:** http://www.youtube.com/watch?v=w-iMDg5fh20
- **Playlist:** https://www.youtube.com/playlist?list=PLdpzxOOAlwvI0O4PeKVV1-yJoX2AqIWuf
- **Published:** 2023-09-12 | **Duration:** 41m 44s
- **Companion Repo:** https://github.com/iam-veeramalla/terraform-zero-to-hero

## Reference HCL Snippets
```hcl
provider "aws" {
  region = "us-east-1"
}

provider "aws" {
  alias  = "us_west_2"
  region = "us-west-2"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Target deployment environment"
}

resource "aws_security_group" "ssh_sg" {
  name        = "ssh-conditional-sg"
  description = "Conditional SSH CIDR example"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.environment == "prod" ? var.prod_subnet_cidr : var.dev_subnet_cidr]
  }
}
```
