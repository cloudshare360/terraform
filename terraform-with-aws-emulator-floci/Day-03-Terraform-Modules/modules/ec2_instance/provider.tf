provider "aws" {
  alias = "floci"
  region                  = var.aws_region
  skip_credentials_validation = true
  skip_region_validation    = true

  endpoints {
    ec2 = var.aws_endpoint_url
  }
}
