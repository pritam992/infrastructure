
terraform {
  backend "s3" {
    bucket  = "infrastructure-project-prod"
    key     = "infrastructure/Production/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}
