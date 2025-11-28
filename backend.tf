terraform {
  backend "s3" {
    bucket       = "terraform-state-file-s3-223"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}