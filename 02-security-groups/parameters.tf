resource "aws_ssm_parameter" "jenkins_master_sg_id" {
  name   = "/${var.project}/${var.environment}/jenkins_master_sg_id"
  type   = "SecureString"
  value  = aws_security_group.jenkins_master.id
  key_id = "alias/aws/ssm"
}

resource "aws_ssm_parameter" "jenkins_node_sg_id" {
  name   = "/${var.project}/${var.environment}/jenkins_node_sg_id"
  type   = "SecureString"
  value  = aws_security_group.jenkins_node.id
  key_id = "alias/aws/ssm"
}

resource "aws_ssm_parameter" "sonarqube_sg_id" {
  name   = "/${var.project}/${var.environment}/sonarqube_sg_id"
  type   = "SecureString"
  value  = aws_security_group.sonarqube.id
  key_id = "alias/aws/ssm"
}


resource "aws_ssm_parameter" "jenkins_nginx_sg_id" {
  name   = "/${var.project}/${var.environment}/jenkins_nginx_sg_id"
  type   = "SecureString"
  value  = aws_security_group.jenkins_nginx.id
  key_id = "alias/aws/ssm"
}

resource "aws_ssm_parameter" "mobSF_sg_id" {
  name   = "/${var.project}/${var.environment}/mobSF_sg_id"
  type   = "SecureString"
  value  = aws_security_group.mobSF.id
  key_id = "alias/aws/ssm"
}
