resource "aws_ecr_repository" "ecr-dev" {
  count                = length(var.components)
  name                 = "${var.project}/${var.environment}/${var.components[count.index]}"
  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = true
  }
}