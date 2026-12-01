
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
