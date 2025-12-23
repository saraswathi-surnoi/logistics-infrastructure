resource "aws_security_group" "jenkins_master" {
  name        = "${var.project}-jenkins-master"
  description = "allowing 8080, SSH,HTTP"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-jenkins-master"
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

resource "aws_security_group_rule" "jenkins_from_nginx" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.jenkins_master.id
  source_security_group_id = aws_security_group.jenkins_nginx.id
  description              = "Allow Nginx reverse proxy to access Jenkins"
}

resource "aws_security_group_rule" "jenkins_master_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.jenkins_master.id
  description       = "Allow all outbound traffic from jenkins-master instance for updates, backups, and monitoring"
}

resource "aws_security_group" "jenkins_node" {
  name        = "${var.project}-jenkins-node"
  description = "allowing 8080, SSH"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-jenkins-node"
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
  description       = "Allow all outbound traffic from jenkins-node instance for updates, backups, and monitoring"
}

resource "aws_security_group" "sonarqube" {
  name        = "${var.project}-sonarqube"
  description = "allowing 9000, SSH"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-sonarqube"
    }
  )
}

resource "aws_security_group_rule" "sonarqube_ingress_rules" {
  count             = length(var.sonarqube_ports)
  type              = "ingress"
  from_port         = var.sonarqube_ports[count.index]
  to_port           = var.sonarqube_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.jenkins_ingress_cidrs #VPN and private subents
  security_group_id = aws_security_group.sonarqube.id
  description       = "Allow inbound on port ${var.sonarqube_ports[count.index]}"
}

resource "aws_security_group_rule" "sonarqube_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.sonarqube.id
  description       = "Allow all outbound traffic from sonarqube instance for updates, backups, and monitoring"
}



resource "aws_security_group" "jenkins_nginx" {
  name        = "${var.project}-jenkins-nginx"
  description = "allowing 80, SSH"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-jenkins-nginx"
    }
  )
}

resource "aws_security_group_rule" "jenkins_nginx_ingress_rules" {
  count             = length(var.jenkins_nginx_ports)
  type              = "ingress"
  from_port         = var.jenkins_nginx_ports[count.index]
  to_port           = var.jenkins_nginx_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.jenkins_nginx_ingress_cidrs 
  security_group_id = aws_security_group.jenkins_nginx.id
  description       = "Allow inbound on port ${var.jenkins_nginx_ports[count.index]}"
}

resource "aws_security_group_rule" "jenkins_nginx_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.jenkins_nginx.id
  description       = "Allow all outbound traffic from nginx instance for updates, backups, and monitoring"
}

resource "aws_security_group" "mobSF" {
  name        = "${var.project}-jenkins-mobSF"
  description = "allowing 80,8000, SSH"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(
    var.sg_tags,
    {
      Name = "${var.project}-jenkins-mobSF"
    }
  )
}

resource "aws_security_group_rule" "mobSF_ingress_rules" {
  count             = length(var.jenkins_mobSF_ports)
  type              = "ingress"
  from_port         = var.jenkins_mobSF_ports[count.index]
  to_port           = var.jenkins_mobSF_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = var.jenkins_mobSF_ingress_cidrs 
  security_group_id = aws_security_group.mobSF.id
  description       = "Allow inbound on port ${var.jenkins_mobSF_ports[count.index]}"
}

resource "aws_security_group_rule" "mobSF_egress_rules" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.mobSF.id
  description       = "Allow all outbound traffic from nginx instance for updates, backups, and monitoring"
}