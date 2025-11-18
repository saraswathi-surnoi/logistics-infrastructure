module "main" {
  for_each               = local.instances
  source                 = "../modules/aws-ec2"
  ami_id                 = data.aws_ami.custom_ami.id
  instance_type          = each.value.instance_type
  vpc_security_group_ids = each.value.security_group_ids
  key_name               = var.key_name
  project                = var.project
  environment            = var.environment
  component              = each.value.component
  subnet_id              = local.subnet_id
  file_name              = var.file_name
  volume_size            = each.value.volume_size
}

resource "aws_route53_record" "jenkins_master_records" {
  for_each = module.main
  zone_id  = aws_route53_zone.private_zone.id
  name     = each.key
  type     = var.jenkins_master_records_type
  ttl      = var.jenkins_master_records_ttl
  records  = [module.main.private_ip]
}

# module "jenkins-node-1" {
#   source                 = "../modules/aws-ec2"
#   ami_id                 = data.aws_ami.custom_ami.id
#   instance_type          = var.node_1_instance_type
#   vpc_security_group_ids = local.node_security_group_ids
#   key_name               = var.key_name
#   project                = var.project
#   environment            = var.environment
#   component              = var.node_1
#   subnet_id              = local.subnet_id
#   file_name              = var.file_name
#   volume_size            = var.jenkins_node_1_volume_size
# }

# module "jenkins-node-1" {
#   source                 = "../modules/aws-ec2"
#   ami_id                 = data.aws_ami.custom_ami.id
#   instance_type          = var.node_2_instance_type
#   vpc_security_group_ids = local.node_security_group_ids
#   key_name               = var.key_name
#   project                = var.project
#   environment            = var.environment
#   component              = var.node_2
#   subnet_id              = local.subnet_id
#   file_name              = var.file_name
#   volume_size            = var.jenkins_node_2_volume_size
# }

# module "sonarqube" {
#   source                 = "../modules/aws-ec2"
#   ami_id                 = data.aws_ami.custom_ami.id
#   instance_type          = var.sonarqube_instance_type
#   vpc_security_group_ids = local.node_security_group_ids
#   key_name               = var.key_name
#   project                = var.project
#   environment            = var.environment
#   component              = var.sonarqube
#   subnet_id              = local.subnet_id
#   file_name              = var.file_name
#   volume_size            = var.jenkins_node_2_volume_size
# }



