
# user db
resource "aws_db_instance" "user_db" {
  allocated_storage            = var.allocated_storage
  identifier                   = "${var.project}-${var.environment}-user-db"
  engine                       = var.engine
  engine_version               = var.engine_version
  instance_class               = var.instance_class
  apply_immediately            = var.apply_immediately # make sure , effect immediately or not 
  db_subnet_group_name         = aws_db_subnet_group.user_db.name
  username                     = data.aws_ssm_parameter.user_db_username.value
  password                     = data.aws_ssm_parameter.user_db_password.value
  parameter_group_name         = aws_db_parameter_group.user_db_postgres_custom.name
  skip_final_snapshot          = var.skip_final_snapshot
  vpc_security_group_ids       = [aws_security_group.user_db.id]
  publicly_accessible          = var.publicly_accessible
  performance_insights_enabled = var.performance_insights_enabled
  backup_retention_period      = var.backup_retention_period
  deletion_protection          = var.deletion_protection
  # multi_az               = var.multi_az
  tags = merge(
    var.rds_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-user-db"
    }
  )
}

resource "aws_route53_record" "user_db_record" {
  zone_id = aws_route53_zone.private_zone.zone_id
  name    = "user"
  type    = "CNAME"
  ttl     = 1
  records = [aws_db_instance.user_db.address]
}

# manufacturer db
resource "aws_db_instance" "manufacturer_db" {
  allocated_storage            = var.allocated_storage
  identifier                   = "${var.project}-${var.environment}-manufacturer-db"
  engine                       = var.engine
  engine_version               = var.engine_version
  instance_class               = var.instance_class
  apply_immediately            = var.apply_immediately # make sure , effect immediately or not 
  db_subnet_group_name         = aws_db_subnet_group.manufacturer_db.name
  username                     = data.aws_ssm_parameter.manufacturer_db_username.value
  password                     = data.aws_ssm_parameter.manufacturer_db_password.value
  parameter_group_name         = aws_db_parameter_group.manufacturer_db_postgres_custom.name
  skip_final_snapshot          = var.skip_final_snapshot
  vpc_security_group_ids       = [aws_security_group.manufacturer_db.id]
  publicly_accessible          = var.publicly_accessible
  performance_insights_enabled = var.performance_insights_enabled
  backup_retention_period      = var.backup_retention_period
  deletion_protection          = var.deletion_protection
  # multi_az               = var.multi_az
  tags = merge(
    var.rds_tags,
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-manufacturer-db"
    }
  )
}

resource "aws_route53_record" "manufacturer_db_record" {
  zone_id = aws_route53_zone.private_zone.zone_id
  name    = "manufacturer"
  type    = "CNAME"
  ttl     = 1
  records = [aws_db_instance.manufacturer_db.address]
}