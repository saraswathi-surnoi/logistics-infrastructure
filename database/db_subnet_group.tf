
resource "aws_db_subnet_group" "dev_db" {
  name       = "${var.project}-${terraform.workspace}-db-postgres-subnet-group"
  subnet_ids = split(",", data.aws_ssm_parameter.dev_database_subnets.value) # change vpc subnets

  tags = {
      Name = "${var.project}-${terraform.workspace}-db"
    }
}
