resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = var.vpc_security_group_ids
  subnet_id              = var.subnet_id
  iam_instance_profile   = var.iam_instance_profile
  monitoring             = var.monitoring
  key_name               = var.key_name
  ebs_optimized          = var.ebs_optimized

  root_block_device {
    volume_size = var.volume_size
  }

  # Fix CKV_AWS_79 - Require IMDSv2
  metadata_options {
    http_tokens                 = "required"
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
  }

  tags = merge(
    local.common_tags,
    var.ec2_tags,
    {
      Name = "${var.project}-${var.environment}-${var.component}"
    }
  )
}

# resource "terraform_data" "main" {
#   triggers_replace = [aws_instance.main.id]
#   provisioner "file" {
#     source      = var.script_file
#     destination = "/tmp/config.sh"
#     connection {
#       type        = "ssh"
#       user        = var.user
#       private_key = file(var.file_name) # Path to your private key
#       host        = var.host
#     }
#   }
#   provisioner "remote-exec" {
#     connection {
#       type        = "ssh"
#       user        = var.user
#       private_key = file(var.file_name) # Path to your private key
#       host        = var.host
#     }
#     inline = [
#       "chmod +x /tmp/config.sh",
#       "/tmp/config.sh"
#     ]
#   }
# }