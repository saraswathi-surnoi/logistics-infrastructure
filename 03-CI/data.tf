data "aws_ami" "custom_ami" {
  owners      = ["361769585646"]
  most_recent = true
  filter {
    name   = "name"
    values = ["logistics-mot-ubuntu-base-v1.0.0"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/dev/vpc_id"
}

data "aws_ssm_parameter" "dev_private_subnets" {
  name = "/${var.project}/dev/private_subnets"
}


data "aws_ssm_parameter" "jenkins_master_sg_id" {
  name = "/${var.project}/dev/jenkins_master_sg_id"
}

data "aws_ssm_parameter" "jenkins_node_sg_id" {
  name = "/${var.project}/dev/jenkins_node_sg_id"
}

data "aws_ssm_parameter" "private_host_zone_id" {
  name = "/${var.project}/dev/private_host_zone"
}