data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/dev/vpc_id"
}

data "aws_ssm_parameter" "dev_database_subnets" {
  name = "/${var.project}/dev/database_subnets"
}



# user db
data "aws_ssm_parameter" "user_db_username" {
  for_each = local.db_secrets
  name     = "/${var.project}/${var.environment}/postgres/${each.key}/admin_username"
}

data "aws_ssm_parameter" "user_db_password" {
  for_each = local.db_secrets
  name     = "/${var.project}/${var.environment}/postgres/${each.key}/admin_password"
}
