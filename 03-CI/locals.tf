


locals {
  master_security_group_ids = [data.aws_ssm_parameter.jenkins_master_sg_id.value]
  node_security_group_ids   = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
  subnet_id                 = split(",", data.aws_ssm_parameter.dev_private_subnets.value)[0]
}


locals {
  instances = {
    jenkins = {
      instance_type      = "t3a.medium"
      volume_size        = 80
      component          = "master"
      security_group_ids = [data.aws_ssm_parameter.jenkins_master_sg_id.value]
    }
    node_1 = {
      instance_type      = "t3a.medium"
      volume_size        = 50
      component          = "node-1"
      security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
    }
    node_2 = {
      instance_type      = "t3a.medium"
      volume_size        = 50
      component          = "node-2"
      security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
    }
  }
}