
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

vpc_security_group_ids = [
  "sg-0f01335736bdc1fd8"
]

instance_name = "Cloud-Master-Academy-Development-Instance"

existing_s3_bucket_name = "your-existing-dev-bucket-name"