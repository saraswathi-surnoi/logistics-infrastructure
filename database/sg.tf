resource "aws_security_group" "user_db" {
  name        = "${var.project}-${var.environment}-user-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-user_db"
    }
  )
}