# Day-05: Terraform Provisioners

## Learning Objective
Use Terraform provisioners (`file`, `remote-exec`, `local-exec`) to bootstrap EC2 instances after creation — including deploying a Flask app.

## Source
Based on [Terraform Zero to Hero - Day 5](https://youtu.be/JEDp4orr_K8) by Abhishek Veeramalla.

## Hands-On Code
All code for this day lives in the `Day-05-VPC-EC2-Provisioners/` folder.

### Files
| File | Purpose |
|------|---------|
| `main.tf` | VPC, subnet, IGW, route table, security group, key pair, EC2 with provisioners |
| `app.py` | Flask application copied to the EC2 instance |
| `scripts/hello.sh` | Provisioner script for Day-05 |

### `main.tf` (key sections)
```hcl
provider "aws" {
  region = "us-east-1"
}

variable "cidr" {
  default = "10.0.0.0/16"
}

resource "aws_key_pair" "example" {
  key_name   = "terraform-demo-abhi"
  public_key = file("~/.ssh/id_rsa.pub")  # Replace with your public key path
}

resource "aws_instance" "server" {
  ami                    = "ami-0261755bbcb8c4a84"
  instance_type          = "t2.micro"
  key_name      = aws_key_pair.example.key_name
  vpc_security_group_ids = [aws_security_group.webSg.id]
  subnet_id              = aws_subnet.sub1.id

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("~/.ssh/id_rsa")
    host        = self.public_ip
  }

  provisioner "file" {
    source      = "app.py"
    destination = "/home/ubuntu/app.py"
  }

  provisioner "remote-exec" {
    inline = [
      "echo 'Hello from the remote instance'",
      "sudo apt update -y",
      "sudo apt-get install -y python3-pip",
      "cd /home/ubuntu",
      "sudo pip3 install flask",
      "sudo python3 app.py &",
    ]
  }
}
```

### `app.py`
```python
from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello():
    return "Hello, Terraform!"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
```

## Step-by-Step Instructions

### Prerequisites
1. Complete Day-01 through Day-04 first
2. Generate an SSH key pair if you don't have one:
   ```bash
   ssh-keygen -t rsa -b 2048 -f ~/.ssh/id_rsa
   ```
3. Replace AMI ID (`ami-0261755bbcb8c4a84`) with one valid for your region

### Execute
```bash
terraform init
terraform plan
terraform apply
terraform destroy  # clean up when done
```

### What You'll Learn
- `aws_key_pair` resource for SSH access
- `connection` block for SSH-based provisioning
- `provisioner "file"` — copy files from local to remote
- `provisioner "remote-exec"` — run commands on the remote instance
- `provisioner "local-exec"` — run commands locally (not in this example but part of Day-5 concepts)
- User data vs provisioners: when to use each

### Validation
```bash
terraform fmt -check
# Note: terraform validate will error on file("~/.ssh/id_rsa.pub) unless the SSH key file exists locally.
# This is expected — create your SSH key first, then validation passes.
```

### Important Notes
- `file("~/.ssh/id_rsa.pub")` requires the SSH public key to exist on your local machine
- The `remote-exec` provisioner requires SSH access to the instance (security group must allow port 22)
- Provisioners run only during `create`, not on every `apply` (unless using `when = always` or `on_failure = continue`)

## Previous Step

Return to [Day-04 Remote Backend Locking](../Day-04-Remote-Backend-State-Locking/README.md) to review remote backends and state locking.

## Next Step

Proceed to [Day-06 Terraform Workspaces](../Day-06-Terraform-Workspaces/README.md) to learn about Terraform workspaces for multi-environment deployments.
