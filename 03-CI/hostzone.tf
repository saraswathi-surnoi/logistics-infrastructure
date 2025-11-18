resource "aws_route53_zone" "private_zone" {
  name = var.private_zone
  vpc {
    vpc_id = data.aws_ssm_parameter.vpc_id.value
  }
}
