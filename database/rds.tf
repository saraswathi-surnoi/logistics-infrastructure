module "database" {
  source = "../modules/aws-rds"
  allocated_storage = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage

  project = var.project
  environment = var.environment
  service =  var.service
  instance_class = var.instance_class
  apply_immediately =  var.apply_immediately
  db_subnet_group_name         = aws_db_subnet_group.dev_db.name
  
  username                     = data.aws_ssm_parameter.user_db_password.value
  password                     = data.aws_ssm_parameter.user_db_password.value
  
  parameter_group_name         = module.user_db_pg.name
  skip_final_snapshot          = var.skip_final_snapshot
  
  vpc_security_group_ids       = [aws_security_group.user_db.id]
  publicly_accessible          = var.publicly_accessible
  
  performance_insights_enabled = var.performance_insights_enabled
  backup_retention_period      = var.backup_retention_period
  deletion_protection          = var.deletion_protection

#   monitoring_interval          = var.monitoring_interval
#   monitoring_role_arn          = var.monitoring_role_arn
#   multi_az                     = var.multi_az
}