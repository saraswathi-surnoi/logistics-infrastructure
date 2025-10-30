
resource "aws_db_instance" "user_db" {
  allocated_storage       = 20
  identifier              = "${var.project}-${var.environment}-user-db"
  engine                  = "postgres"
  engine_version          = "15.13"
  instance_class          = var.instance_class
  apply_immediately       = false # make sure , effect immediately or not 
  db_subnet_group_name    = aws_db_subnet_group.user_db.name
  username                = data.aws_ssm_parameter.username.value
  password                = data.aws_ssm_parameter.password.value
  parameter_group_name    = aws_db_parameter_group.user_db_postgres_custom.name
  skip_final_snapshot     = true
  vpc_security_group_ids  = [aws_security_group.user_db.id]
  publicly_accessible     = false
  performance_insights_enabled = true
  backup_retention_period = 1 # everyday 
  tags = merge(
    var.rds_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-user-db"
    }
  )
}

# resource "aws_route53_record" "postgres" {
#   zone_id = data.aws_ssm_parameter.zone_id.value
#   name    = "write-${var.project}.${var.domain}"
#   type    = "CNAME"
#   ttl     = 1
#   records = [aws_db_instance.default.address]
# }