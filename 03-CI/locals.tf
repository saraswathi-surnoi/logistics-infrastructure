


locals {
  master_security_group_ids = [data.aws_ssm_parameter.jenkins_master_sg_id.value]
  node_security_group_ids   = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
  nginx_security_group_ids  = [data.aws_ssm_parameter.nginx_sg_id.value]
  subnet_id                 = split(",", data.aws_ssm_parameter.dev_private_subnets.value)[0]
  public_subnet_id          = split(",", data.aws_ssm_parameter.dev_public_subnets.value)[0]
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
    node_3 = {
      instance_type      = "t3a.medium"
      volume_size        = 50
      component          = "node-3"
      security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
    }
    sonarqube = {
      instance_type      = "t3a.medium"
      volume_size        = 50
      component          = "sonarqube"
      security_group_ids = [data.aws_ssm_parameter.sonarqube_sg_id.value]
    }
    aiml_node = {
      instance_type      = "t3a.xlarge"
      volume_size        = 50
      component          = "aiml-node"
      security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
    }
    frontend_node = {
      instance_type      = "t3a.xlarge"
      volume_size        = 50
      component          = "frontend-node"
      security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
    }
    deploy_node = {
      instance_type      = "t3a.medium"
      volume_size        = 50
      component          = "deploy-node-1"
      security_group_ids = [data.aws_ssm_parameter.jenkins_node_sg_id.value]
    }
    # mobSF = {
    #   instance_type      = "t3a.large"
    #   volume_size        = 50
    #   component          = "mobSF"
    #   security_group_ids = [data.aws_ssm_parameter.mobSF_sg_id.value]
    # }
  }
}