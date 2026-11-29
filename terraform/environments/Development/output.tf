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

# CloudFront Outputs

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

# Route 53 Outputs

# output "route53_hosted_zone_id" {
#   description = "Route 53 Hosted Zone ID"
#   value       = module.route53.hosted_zone_id
# }

# VPC Outputs

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = module.vpc.public_route_table_id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = module.vpc.private_route_table_id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = module.vpc.internet_gateway_id
}

# S3 Outputs
# Keep these only if the module is declared with the exact name "dev-s3".

# output "s3_bucket_id" {
#   value = module.dev-s3.bucket_id
# }

# output "s3_bucket_arn" {
#   value = module.dev-s3.bucket_arn
# }

# output "s3_bucket_name" {
#   value = module.dev-s3.bucket_name
# }