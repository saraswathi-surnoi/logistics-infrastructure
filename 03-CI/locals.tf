


locals {
  master_security_group_ids = [data.aws_ssm_parameter.jenkins_master_sg_id.value]
  node_security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
  subnet_id          = split(",", data.aws_ssm_parameter.dev_private_subnets.value)[0]
  host               = module.jenkins-master.private_ip
}


locals {
  instances ={
    master ={
      instance_type = "t3a.medium"
      volume_size   = 80
      component     = "master"
      security_group_ids  = [data.aws_ssm_parameter.jenkins_master_sg_id.value]
    }
    node_1 ={
      instance_type = "t3a.medium"
      volume_size   = 50
      component     = "node-1"
      security_group_ids  = [data.aws_ssm_parameter.node_security_group_ids.value]
    }
    node_2 ={
      instance_type = "t3a.medium"
      volume_size   = 50
      component     = "node-2"
      security_group_ids  = [data.aws_ssm_parameter.node_security_group_ids.value]
    }
  }
}