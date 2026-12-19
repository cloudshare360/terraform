# Day-05 VPC EC2 Provisioners

VPC, subnet, internet gateway, route table, security group, and EC2 instance with local-exec provisioner on the Floci AWS emulator.

## Resources Created

- `aws_vpc.main` — VPC
- `aws_internet_gateway.gw` — Internet gateway
- `aws_subnet.public` — Public subnet
- `aws_route_table.public` — Public route table
- `aws_route_table_association.public` — Route table association
- `aws_security_group.ssh_sg` — Security group
- `aws_instance.example` — EC2 instance with local-exec provisioner

> **Note:** `file` and `remote-exec` provisioners require SSH connectivity and were removed for Floci compatibility. Only `local-exec` remains.

## Prerequisites

- Floci emulator running on `localhost:4566`
- Terraform >= 1.0

## Usage

```bash
cd Day-05-VPC-EC2-Provisioners

# Set Floci environment variables
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_DEFAULT_REGION=us-east-1
export AWS_ENDPOINT_URL=http://localhost:4566

# Initialize and apply
terraform init
terraform plan
terraform apply -auto-approve
```

## Outputs

- `vpc_id` — ID of the VPC
- `subnet_id` — ID of the public subnet
- `instance_id` — ID of the EC2 instance
- `instance_public_ip` — Public IP of the EC2 instance

## Clean Up / Destroy

To destroy all resources created by this configuration:

```bash
terraform destroy -auto-approve
```

This terminates the EC2 instance and removes the VPC, subnet, internet gateway, route table, route table association, and security group, then cleans up Terraform state. With Floci (AWS emulator) there is no bill, but `terraform destroy` is the equivalent cleanup step you would use against real AWS to avoid charges.
