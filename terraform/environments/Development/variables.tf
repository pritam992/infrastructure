
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "aws_profile" {
  description = "AWS CLI profile"
  type        = string
  default     = "default"
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "existing_s3_bucket_name" {
  description = "Existing S3 bucket name"
  type        = string
}

variable "cloudfront_default_root_object" {
  description = "Default website page"
  type        = string
  default     = "index.html"
}

variable "cloudfront_spa_mode" {
  description = "Enable SPA mode"
  type        = bool
  default     = false
}


variable "vpc_cidr" {
  type = string
}

variable "availability_zones" {
  type = list(string)
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

##Load Balancer Variables##


variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "ID of the existing VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs of at least two public subnets in different Availability Zones"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_ids) >= 2
    error_message = "The ALB requires at least two public subnets."
  }
}

variable "target_instance_ids" {
  description = "EC2 instance IDs to register with the target group"
  type        = list(string)
}

variable "listener_port" {
  description = "Port exposed by the ALB listener"
  type        = number
  default     = 80
}

variable "target_port" {
  description = "Port on which the EC2 application listens"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "HTTP path used for target health checks"
  type        = string
  default     = "/"
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to access the ALB"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "alb_target_instance_ids" {
  description = "EC2 instance IDs registered with the ALB"
  type        = list(string)
}