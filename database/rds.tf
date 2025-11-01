module "database" {
  for_each       = local.databases
  source         = "../modules/aws-rds"
  project        = var.project
  environment    = var.environment
  engine         = var.engine
  engine_version = var.engine_version

  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage

  instance_class       = each.value.instance_class
  service              = each.value.service
  apply_immediately    = each.value.apply_immediately
  db_subnet_group_name = each.value.subnet_group_name

  username = each.value.username
  password = each.value.password

  parameter_group_name         = each.value.parameter_group_name
  vpc_security_group_ids       = [each.value.security_group_id]
  skip_final_snapshot          = each.value.skip_final_snapshot
  publicly_accessible          = each.value.publicly_accessible
  performance_insights_enabled = each.value.performance_insights_enabled
  backup_retention_period      = each.value.backup_retention_period
  deletion_protection          = each.value.deletion_protection
  monitoring_interval          = each.value.monitoring_interval
  monitoring_role_arn          = each.value.monitoring_role_arn
  multi_az                     = each.value.multi_az
}

# --- Private Route 53 Record for each RDS instance ---
resource "aws_route53_record" "rds_records" {
  for_each = module.database.address_endpoint

  zone_id = aws_route53_zone.private_zone.zone_id
  name    = "${each.key}.${var.environment}.${var.project}" # e.g., user.dev.logistics
  type    = "CNAME"
  ttl     = 300

  # Each module exposes the RDS address output
  records = [each.value.address]
}