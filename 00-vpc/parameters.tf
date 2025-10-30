resource "aws_ssm_parameter" "vpc_id" {
  name   = "/${var.project}/${local.environment[terraform.workspace]}/vpc_id"
  type   = "SecureString"
  value  = module.vpc.vpc_id
  key_id = "alias/aws/ssm"
}

resource "aws_ssm_parameter" "public_subnets" {
  name   = "/${var.project}/${local.environment[terraform.workspace]}/public_subnets"
  type   = "SecureString"
  value  = join(",", module.vpc.public_subnets)
  key_id = "alias/aws/ssm"
}

resource "aws_ssm_parameter" "private_subnets" {
  name   = "/${var.project}/${local.environment[terraform.workspace]}/private_subnets"
  type   = "SecureString"
  value  = join(",", module.vpc.private_subnets)
  key_id = "alias/aws/ssm"
}

resource "aws_ssm_parameter" "database_subnets" {
  name   = "/${var.project}/${local.environment[terraform.workspace]}/database_subnets"
  type   = "SecureString"
  value  = join(",", module.vpc.database_subnets)
  key_id = "alias/aws/ssm"
}
