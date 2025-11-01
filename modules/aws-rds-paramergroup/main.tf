resource "aws_db_parameter_group" "this" {
  name        = "${var.project}-${var.environment}-${var.db_name}-pg"
  family      = var.engine_family
  description = "Custom DB parameters for ${var.project}-${var.environment}"

  dynamic "parameter" {
    for_each = var.parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = lookup(parameter.value, "apply_method", "pending-reboot")
    }
  }
}

