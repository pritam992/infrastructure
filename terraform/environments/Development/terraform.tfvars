
# AWS Configuration

aws_region  = "ap-south-1"
aws_profile = "default"

# Project Configuration

project_name = "Cloud-Master-Academy"
environment  = "Development"

# EC2 Configuration

ami_id        = "ami-07fc49651f62c2488"
instance_type = "t3.micro"

subnet_id = "subnet-002323bc37553b006"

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
vpc_security_group_ids = [
  "sg-0f01335736bdc1fd8"
]

instance_name = "Cloud-Master-Academy-Development-EC2"
