# locals {
#   environment = {
#     dev  = "dev"
#     qa   = "qa"
#     prod = "prod"
#   }
# }

locals {
  databases = {
    user = {
      service                      = "user"
      instance_class               = "db.t3.small"
      username                     = data.aws_ssm_parameter.user_db_username.value
      password                     = data.aws_ssm_parameter.user_db_password.value
      parameter_group_name         = module.user_db_pg.name
      sg_ids                       = aws_security_group.user_db.id
      subnet_group_name            = aws_db_subnet_group.dev_db.name
      vpc_security_group_ids       = [aws_security_group.user_db.id]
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