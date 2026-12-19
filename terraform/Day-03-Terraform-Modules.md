# Day-3 | Terraform Zero to Hero — Terraform Modules

- **Channel:** Abhishek.Veeramalla
- **Video URL:** http://www.youtube.com/watch?v=xBWmBPVTums
- **Playlist:** https://www.youtube.com/playlist?list=PLdpzxOOAlwvI0O4PeKVV1-yJoX2AqIWuf
- **Published:** 2023-09-14 | **Duration:** 49m 50s
- **Companion Repo:** https://github.com/iam-veeramalla/terraform-zero-to-hero

## Reference Layout & Snippets
```hcl
module "ec2_instance" {
  source              = "./modules/ec2_instance"
  ami_value           = "ami-0c55b159cbfafe1f0"
  instance_type_value = "t2.micro"
  subnet_id_value     = "subnet-0123456789abcdef0"
}
```
