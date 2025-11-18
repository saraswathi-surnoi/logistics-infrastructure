module "jenkins-master" {
  source                 = "../modules/aws-ec2"
  ami_id                 = data.aws_ami.custom_ami.id
  instance_type          = var.instance_type
  vpc_security_group_ids = local.security_group_ids
  key_name               = var.key_name
  project                = var.project
  environment            = var.environment
  component              = var.master_component
  script_file            = var.jenkins_master_script_file
  subnet_id              = local.subnet_id
  file_name              = var.file_name
  volume_size            = var.volume_size
  host                   = local.host
}

resource "aws_route53_record" "jenkins_master_records" {
  zone_id = data.aws_ssm_parameter.private_host_zone_id.value
  name    = var.jenkins_record_name
  type    = var.jenkins_master_records_type
  ttl     = var.jenkins_master_records_ttl
  records = [module.jenkins-master.private_ip]
}