# user db
module "user_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "user-db"
  parameters  = var.common_user_parameters
}
