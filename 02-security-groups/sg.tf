resource "aws_security_group" "jenkins_master" {
  name        = "${var.project}-${var.environment}-jenkins-master"
  description = "allowing 8080, SSH,HTTP"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-jenkins-master"
    }
  )
}

resource "aws_security_group_rule" "jenkins_master_ingress_rules" {
  count             = length(var.jenkins_master_ports)
  type              = "ingress"
  from_port         = var.jenkins_master_ports[count.index]
  to_port           = var.jenkins_master_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.jenkins_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.jenkins_master.id
  description       = "Allow inbound on port ${var.jenkins_master_ports[count.index]}"
}

resource "aws_security_group_rule" "jenkins_master_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.jenkins_master.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}

resource "aws_security_group" "jenkins_node" {
  name        = "${var.project}-${var.environment}-jenkins-node"
  description = "allowing 8080, SSH"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-${var.environment}-jenkins-node"
    }
  )
}

resource "aws_security_group_rule" "jenkins_node_ingress_rules" {
  count             = length(var.jenkins_node_ports)
  type              = "ingress"
  from_port         = var.jenkins_node_ports[count.index]
  to_port           = var.jenkins_node_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.jenkins_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.jenkins_node.id
  description       = "Allow inbound on port ${var.jenkins_node_ports[count.index]}"
}

resource "aws_security_group_rule" "jenkins_node_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.jenkins_node.id
  description       = "Allow all outbound traffic from RDS instance for updates, backups, and monitoring"
}