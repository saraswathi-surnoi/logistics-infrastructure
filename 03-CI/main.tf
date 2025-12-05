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
  type     = var.records_type
  ttl      = var.records_ttl
  records  = [each.value.private_ip]
}

module "jenkins_nginx" {
  source                 = "../modules/aws-ec2"
  ami_id                 = data.aws_ami.custom_ami.id
  instance_type          = var.nginx_instance_type
  vpc_security_group_ids = local.nginx_security_group_ids
  key_name               = var.key_name
  project                = var.project
  environment            = var.environment
  component              = var.nginx_component
  subnet_id              = local.public_subnet_id
  file_name              = var.file_name
  volume_size            = var.nginx_volume_size
}

# resource "aws_route53_record" "jenkins-nginx" {
#   zone_id = data.aws_ssm_parameter.public_zone_id.value
#   name    = "jenkins-logistics-mot.${var.domain}"
#   type    = var.records_type
#   ttl     = var.records_ttl
#   records = [module.jenkins_nginx.public_ip]
# }