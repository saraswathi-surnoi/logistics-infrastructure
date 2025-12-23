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

resource "aws_security_group" "manufacturer_db" {
  name        = "${var.project}-${var.environment}-manufacturer-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-manufacturer_db"
    }
  )
}

resource "aws_security_group_rule" "manufacturer_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.manufacturer_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "manufacturer_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.manufacturer_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "quotations_db" {
  name        = "${var.project}-${var.environment}-quotations-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-quotations_db"
    }
  )
}

resource "aws_security_group_rule" "quotations_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.quotations_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "quotations_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.quotations_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "transporter_db" {
  name        = "${var.project}-${var.environment}-transporter-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-transporter_db"
    }
  )
}

resource "aws_security_group_rule" "transporter_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.transporter_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "transporter_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.transporter_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "driver_db" {
  name        = "${var.project}-${var.environment}-driver-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-driver_db"
    }
  )
}

resource "aws_security_group_rule" "driver_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.driver_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "driver_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.driver_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "tracking_db" {
  name        = "${var.project}-${var.environment}-tracking-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-tracking_db"
    }
  )
}

resource "aws_security_group_rule" "tracking_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.tracking_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "tracking_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.tracking_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "payment_db" {
  name        = "${var.project}-${var.environment}-payment-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-payment_db"
    }
  )
}

resource "aws_security_group_rule" "payment_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.payment_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "payment_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.payment_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "documents_db" {
  name        = "${var.project}-${var.environment}-documents-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-documents_db"
    }
  )
}

resource "aws_security_group_rule" "documents_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.documents_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "documents_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.documents_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "notification_db" {
  name        = "${var.project}-${var.environment}-notification-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-notification_db"
    }
  )
}

resource "aws_security_group_rule" "notification_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.notification_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "notification_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.notification_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "feedback_db" {
  name        = "${var.project}-${var.environment}-feedback-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-feedback_db"
    }
  )
}

resource "aws_security_group_rule" "feedback_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.feedback_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "feedback_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.feedback_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "shipment_db" {
  name        = "${var.project}-${var.environment}-shipment-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-shipment_db"
    }
  )
}

resource "aws_security_group_rule" "shipment_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.shipment_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "shipment_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.shipment_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "broker_db" {
  name        = "${var.project}-${var.environment}-broker-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-broker_db"
    }
  )
}

resource "aws_security_group_rule" "broker_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.broker_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "broker_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.broker_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "driverfeed_db" {
  name        = "${var.project}-${var.environment}-driverfeed-db"
  description = "allowing 5432"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-driverfeed_db"
    }
  )
}

resource "aws_security_group_rule" "driverfeed_db_ingress_rules" {
  count             = length(var.backend_ports)
  type              = "ingress"
  from_port         = var.backend_ports[count.index]
  to_port           = var.backend_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.database_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.driverfeed_db.id
  description       = "Allow inbound PostgreSQL connections from backend on port ${var.backend_ports[count.index]}"
}

resource "aws_security_group_rule" "driverfeed_db_sg_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.driverfeed_db.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}