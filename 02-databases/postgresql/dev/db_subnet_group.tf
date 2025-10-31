
# user db
resource "aws_db_subnet_group" "user_db" {
  name       = "${var.project}-${var.environment}-user-db-postgres-subnet-group"
  subnet_ids = split(",", data.aws_ssm_parameter.database_subnets.value) # change vpc subnets

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-user-db"
    }
  )
}

# manufacturer db
resource "aws_db_subnet_group" "manufacturer_db" {
  name       = "${var.project}-${var.environment}-manufacturer-db-postgres-subnet-group"
  subnet_ids = split(",", data.aws_ssm_parameter.database_subnets.value) # change vpc subnets

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-manufacturer-db"
    }
  )
}