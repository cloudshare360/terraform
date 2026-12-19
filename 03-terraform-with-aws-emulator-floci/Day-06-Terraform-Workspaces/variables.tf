# Example workspace usage commands with Floci:
#
# Start Floci emulator:
#   floci start
#   eval $(floci env)
#
# Create and use workspaces:
#   terraform workspace new dev
#   terraform workspace select dev
#   terraform workspace show
#
#   terraform workspace new prod
#   terraform workspace select prod
#   terraform workspace show
#
# Each workspace maintains its own state file, allowing the same
# configuration to deploy isolated environments (dev, prod, staging)
# against the Floci emulator.

variable "aws_region" {
  description = "AWS region (Floci emulator)"
  type        = string
  default     = "us-east-1"
}

variable "aws_endpoint_url" {
  description = "Floci emulator endpoint URL"
  type        = string
  default     = "http://localhost:4566"
}

variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "subnet_id" {
  description = "Subnet ID for the EC2 instance"
  type        = string
  default     = "subnet-0123456789abcdef0"
}
