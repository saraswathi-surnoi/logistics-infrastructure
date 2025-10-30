module "vpc" {
  source              = "../modules/vpc"
  vpc_cidr_block      = local.cidr_block[terraform.workspace]
  public_cidr_block   = local.public_cidr_block[terraform.workspace]
  private_cidr_block  = local.private_cidr_block[terraform.workspace]
  database_cidr_block = local.database_cidr_block[terraform.workspace]
  environment         = local.environment[terraform.workspace]
  is_peering_required = var.is_peering_required
  project             = var.project
}

# default security group
resource "aws_default_security_group" "default" {
  vpc_id = module.vpc.vpc_id

  ingress = [
    # {
    #   description      = "Allow SSH"
    #   from_port        = 22
    #   to_port          = 22
    #   protocol         = "tcp"
    #   cidr_blocks      = ["0.0.0.0/0"]
    #   ipv6_cidr_blocks = []
    #   prefix_list_ids  = []
    #   security_groups  = []
    #   self             = false
    # },

  ]
  egress  = [
    # {
    #   description      = "Allow all outbound traffic"
    #   from_port        = 0
    #   to_port          = 0
    #   protocol         = "-1"
    #   cidr_blocks      = ["0.0.0.0/0"]
    #   ipv6_cidr_blocks = []
    #   prefix_list_ids  = []
    #   security_groups  = []
    #   self             = false
    # },
  ]

  tags = merge(var.vpc_tags, {
    Name = "${var.project}-${local.environment[terraform.workspace]}-default-sg"
  })
}


# flow logs
# resource "aws_flow_log" "vpc_flow_log" {
#   log_destination_type = "cloud-watch-logs"
#   iam_role_arn          = aws_iam_role.vpc_flow_log_role.arn
#   vpc_id                = module.vpc.vpc_id
#   traffic_type          = "ALL"
# }

# resource "aws_iam_role" "vpc_flow_log_role" {
#   name = "vpc-flow-log-role-${local.environment[terraform.workspace]}"
#   assume_role_policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Action = "sts:AssumeRole"
#         Effect = "Allow"
#         Principal = {
#           Service = "vpc-flow-logs.amazonaws.com"
#         }
#       }
#     ]
#   })
# }

# resource "aws_iam_role_policy" "vpc_flow_log_policy" {
#   name = "vpc-flow-log-policy"
#   role = aws_iam_role.vpc_flow_log_role.id

#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Effect = "Allow"
#         Action = [
#           "logs:CreateLogStream",
#           "logs:PutLogEvents"
#         ]
#         Resource = "${aws_cloudwatch_log_group.vpc_flow_log_group.arn}:*"
#       },
#       {
#         Effect = "Allow"
#         Action = [
#           "logs:CreateLogGroup"
#         ]
#         Resource = aws_cloudwatch_log_group.vpc_flow_log_group.arn
#       },
#       {
#         Effect = "Allow"
#         Action = [
#           "logs:DescribeLogGroups",
#           "logs:DescribeLogStreams"
#         ]
#         Resource = [
#           aws_cloudwatch_log_group.vpc_flow_log_group.arn,
#           "${aws_cloudwatch_log_group.vpc_flow_log_group.arn}:*"
#         ]
#       }
#     ]
#   })
# }


