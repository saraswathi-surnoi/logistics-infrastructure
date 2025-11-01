data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/dev/vpc_id"
}

data "aws_ssm_parameter" "dev_database_subnets" {
  name = "/${var.project}/dev/database_subnets"
}

# user db
data "aws_ssm_parameter" "user_db_username" {
  name = "/${var.project}/${var.environment}/postgres/user/admin_username"
}

data "aws_ssm_parameter" "user_db_password" {
  name = "/${var.project}/${var.environment}/postgres/user/admin_password"
}

# manufacturer db
data "aws_ssm_parameter" "manufacturer_db_username" {
  name = "/${var.project}/${var.environment}/postgres/manufacturer/admin_username"
}

data "aws_ssm_parameter" "manufacturer_db_password" {
  name = "/${var.project}/${var.environment}/postgres/manufacturer/admin_password"
}