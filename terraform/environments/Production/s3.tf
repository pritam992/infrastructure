module "static-asset" {
  source = "../../modules/s3"

  s3_name = "cloudmaster-academy-prod-static-assets"
}