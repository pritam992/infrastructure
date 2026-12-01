terraform {
  backend "s3" {
    bucket  = "infrastructure-project-prod"
    key     = "infrastructure/Production/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}