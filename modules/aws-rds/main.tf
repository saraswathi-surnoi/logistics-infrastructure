resource "aws_db_instance" "rds" {
  allocated_storage            = var.allocated_storage
  max_allocated_storage        = var.max_allocated_storage  

  identifier                   = "${var.project}-${var.environment}-${var.service}-db"

  engine                       = var.engine
  engine_version               = var.engine_version

  instance_class               = var.instance_class

  apply_immediately            = var.apply_immediately # make sure , effect immediately or not 
  
  db_subnet_group_name         = var.db_subnet_group_name
  
  username                     = var.username
  password                     = var.password
  
  parameter_group_name         = var.parameter_group_name
  skip_final_snapshot          = var.skip_final_snapshot
  
  vpc_security_group_ids       = var.vpc_security_group_ids
  publicly_accessible          = var.publicly_accessible
  
  performance_insights_enabled = var.performance_insights_enabled
  backup_retention_period      = var.backup_retention_period
  deletion_protection          = var.deletion_protection

  monitoring_interval          = var.monitoring_interval
  monitoring_role_arn          = var.monitoring_role_arn
  multi_az                     = var.multi_az

  tags = merge(
    var.rds_tags,
    {
      Name = "${var.project}-${var.environment}-${var.service}-db"
    }
  )
}

