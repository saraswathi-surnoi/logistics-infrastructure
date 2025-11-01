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

resource "aws_security_group_rule" "user_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.user_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "user_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.user_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"

}
