module "static-asset" {
  source = "../../modules/s3"

  s3_name = "cloudmaster-academy-dev-static-assets"
}