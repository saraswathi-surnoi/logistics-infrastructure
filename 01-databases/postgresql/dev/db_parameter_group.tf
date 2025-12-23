# user db
module "user_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "user-db"
  parameters  = var.common_user_parameters
}

module "manufacturer_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "manufacturer-db"
  parameters  = var.common_user_parameters
}

module "quotations_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "quotations-db"
  parameters  = var.common_user_parameters
}

module "transporter_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "transporter-db"
  parameters  = var.common_user_parameters
}

module "driver_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "driver-db"
  parameters  = var.common_user_parameters
}

module "tracking_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "tracking-db"
  parameters  = var.common_user_parameters
}

module "payment_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "payment-db"
  parameters  = var.common_user_parameters
}

module "documents_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "documents-db"
  parameters  = var.common_user_parameters
}

module "notification_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "notification-db"
  parameters  = var.common_user_parameters
}

module "feedback_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "feedback-db"
  parameters  = var.common_user_parameters
}

module "shipment_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "shipment-db"
  parameters  = var.common_user_parameters
}

module "broker_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "broker-db"
  parameters  = var.common_user_parameters
}

module "driverfeed_db_pg" {
  source      = "../../../modules/aws-rds-paramergroup"
  project     = var.project
  environment = var.environment
  db_name     = "driverfeed-db"
  parameters  = var.common_user_parameters
}