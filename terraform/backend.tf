
terraform {
  backend "s3" {
    bucket       = "techfest-terraform-state-saleha-2026"
    key          = "techfest/terraform.tfstate"
    region       = "ap-southeast-1"
    encrypt      = true
    use_lockfile = true
  }
}
