variable "project" {
  default = "logistics-mot"
}

variable "description" {
  default = ""
}

variable "environment" {
  default = "dev"
}

variable "instance_class" {
  default = "db.t3.small"
}
variable "engine" {
  default = "postgres"
}

variable "engine_version" {
  default = "17.5"
}

variable "allocated_storage" {
  default = 20
}

variable "max_allocated_storage" {
  default = 30
}


variable "apply_immediately" {
  default = false
}

variable "max_allocated_storage" {
  
}

variable "skip_final_snapshot" {
  default = true
}

variable "publicly_accessible" {
  default = false
}

variable "performance_insights_enabled" {
  default = false
}

variable "db_subnet_group_name" {
  default = ""
}


variable "parameter_group_name" {
  default = ""
}

variable "vpc_security_group_ids" {
  default = []
}

variable "monitoring_interval" {
  default = 60
}

variable "monitoring_role_arn" {
  default = ""
}

variable "rds_tags" {
  default = {
    component  = "db",
    created    = "royal-1158",
    maintained = "devops-team"
  }
}

variable "sg_tags" {
  default = {
    component  = "database",
    created    = "royal-1158",
    maintained = "devops-team"
  }
}

variable "backend_ports" {
  default = [5432]
}

variable "backup_retention_period" {
  default = 2
}

variable "deletion_protection" {
  default = false
}

variable "service" {
  default = ""
}

# prefer to take ssm parameter, for testing 
variable "username" {
  sensitive = true
  default   = ""
}

variable "password" {
  sensitive = true
  default   = ""
}

variable "multi_az" {
  default = false
}
