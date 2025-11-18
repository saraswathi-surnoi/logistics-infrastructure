locals {
  security_group_ids = [data.aws_ssm_parameter.jenkins_master_sg_id.value]
  subnet_id          = split(",", data.aws_ssm_parameter.dev_private_subnets.value)[0]
  host               = module.jenkins-master.private_ip
}