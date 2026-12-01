
module "loadbalancer" {
  source = "../../modules/loadbalancer"

  project_name = var.project_name
  environment  = var.environment

  # Use the existing VPC module outputs
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids

  # EC2 instances registered with the ALB
  target_instance_ids = var.alb_target_instance_ids

  listener_port     = 80
  target_port       = 80
  health_check_path = "/"

  allowed_cidr_blocks = ["0.0.0.0/0"]
}
