
resource "aws_db_subnet_group" "this" {
  name       = lower("${var.project_name}-${var.environment}-db-subnet-group")
  subnet_ids = var.private_subnet_ids

  tags = {
    Name        = lower("${var.project_name}-${var.environment}-db-subnet-group")
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_db_instance" "this" {
  identifier        = lower("${var.project_name}-${var.environment}-mysql")
  engine            = "mysql"
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  storage_type      = "gp3"

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = var.vpc_security_group_ids

  publicly_accessible = false
  multi_az            = false

  storage_encrypted = true

  backup_retention_period = 7
  skip_final_snapshot    = true
  deletion_protection    = false

  tags = {
    Name        = lower("${var.project_name}-${var.environment}-mysql")
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

