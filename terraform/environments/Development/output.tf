# ============================================================
# CloudFront Outputs
# ============================================================

# output "cloudfront_distribution_id" {
#   description = "CloudFront distribution ID"
#   value       = module.cloudfront.distribution_id
# VPC Outputs

# output "vpc_id" {
#   description = "DEV VPC ID"
#   value       = module.vpc.vpc_id
# }

# output "vpc_cidr" {
#   description = "DEV VPC CIDR"
#   value       = module.vpc.vpc_cidr
# }

# output "public_subnet_ids" {
#   description = "Public subnet IDs"
#   value       = module.vpc.public_subnet_ids
# }

# output "private_subnet_ids" {
#   description = "Private subnet IDs"
#   value       = module.vpc.private_subnet_ids
# }

# output "nat_gateway_id" {
#   description = "NAT Gateway ID"
#   value       = module.vpc.nat_gateway_id
# }

# Security Outputs

# output "app_security_group_id" {
#   description = "Application security group ID"
#   value       = module.security.app_security_group_id
# }

# output "rds_security_group_id" {
#   description = "RDS security group ID"
#   value       = module.security.rds_security_group_id
# }

# # output "s3_endpoint_id" {
# #   description = "S3 Gateway endpoint ID"
# #   value       = module.s3_endpoint.s3_endpoint_id
# # }

# output "rds_subnet_group_name" {
#   description = "Private RDS DB subnet group name"
#   value       = module.rds_networking.rds_subnet_group_name
# }

# ============================================================
# CloudFront - Development Outputs
# ============================================================

# ============================================================
# CloudFront - Development Outputs
# ============================================================

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID"
  value       = module.cloudfront.distribution_id
}


output "cloudfront_distribution_domain_name" {
  description = "CloudFront domain name"
  value       = module.cloudfront.distribution_domain_name
}

output "cloudfront_website_url" {
  description = "HTTPS URL for the static website"
  value       = "https://${module.cloudfront.distribution_domain_name}"
}

output "cloudfront_distribution_arn" {
  description = "CloudFront distribution ARN"
  value       = module.cloudfront.distribution_arn
}

##load balancer outputs##


output "loadbalancer_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.application.arn
}

output "loadbalancer_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.application.dns_name
}

output "loadbalancer_zone_id" {
  description = "Route 53 hosted zone ID of the ALB"
  value       = aws_lb.application.zone_id
}

output "target_group_arn" {
  description = "ARN of the EC2 target group"
  value       = aws_lb_target_group.application.arn
}

output "loadbalancer_security_group_id" {
  description = "Security group ID attached to the ALB"
  value       = aws_security_group.loadbalancer.id
}

output "alb_dns_name" {
  description = "DNS name of the Development ALB"
  value       = module.loadbalancer.loadbalancer_dns_name
}

output "alb_arn" {
  description = "ARN of the Development ALB"
  value       = module.loadbalancer.loadbalancer_arn
}

output "alb_target_group_arn" {
  description = "ARN of the Development ALB target group"
  value       = module.loadbalancer.target_group_arn
}