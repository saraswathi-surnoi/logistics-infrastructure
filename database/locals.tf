locals {
  db_secrets = toset(["user"])
}


locals {
  databases = {
    user = {
      service                      = "user"
      instance_class               = "db.t3.small"
      username                     = data.aws_ssm_parameter.db_username["user"].value
      password                     = data.aws_ssm_parameter.db_password["user"].value
      parameter_group_name         = module.user_db_pg.name
      sg_ids                       = aws_security_group.user_db.id
      subnet_group_name            = aws_db_subnet_group.dev_db.name
      security_group_id            = aws_security_group.user_db.id
      apply_immediately            = false
      skip_final_snapshot          = true
      publicly_accessible          = false
      performance_insights_enabled = false
      backup_retention_period      = 2
      deletion_protection          = false
      monitoring_interval          = 0
      monitoring_role_arn          = null
      multi_az                     = false
    }
  }
}