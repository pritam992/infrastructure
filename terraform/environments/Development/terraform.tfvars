
# AWS Configuration

aws_region  = "ap-south-1"
aws_profile = "default"

# Project Configuration

project_name = "Cloud-Master-Academy-Web-App-dev"
environment  = "dev"

# Existing S3 Bucket

existing_s3_bucket_name = "prjct1-user-upload-ec2-s3-durga-dev"

# CloudFront Configuration

cloudfront_default_root_object = "index.html"

# Traditional static website: false
cloudfront_spa_mode = false

vpc_cidr = "192.172.0.0/24"

availability_zones = ["ap-south-1a", "ap-south-1b"]

public_subnet_cidrs = [
  "192.172.0.0/26",
  "192.172.0.64/26"
]

private_subnet_cidrs = [
  "192.172.0.128/26",
  "192.172.0.192/26"
]

alb_target_instance_ids = [
  //replace the actual instance IDs of your EC2 instances here
  "i-actual-instance-id-1", 
  "i-actual-instance-id-2"
]