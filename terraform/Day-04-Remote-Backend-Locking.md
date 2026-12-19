# Day-4 | Terraform Zero to Hero — State Deep Dive, Remote Backend & Locking

- **Channel:** Abhishek.Veeramalla
- **Video URL:** http://www.youtube.com/watch?v=UhNpn7lVRBY
- **Playlist:** https://www.youtube.com/playlist?list=PLdpzxOOAlwvI0O4PeKVV1-yJoX2AqIWuf
- **Published:** 2023-09-15 | **Duration:** 50m 31s
- **Companion Repo:** https://github.com/iam-veeramalla/terraform-zero-to-hero

## Reference Backend Block
```hcl
terraform {
  backend "s3" {
    bucket         = "replace-with-unique-tfstate-bucket"
    key            = "abhishek/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
  }
}
```
