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

variable "apply_immediately" {
  default = false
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

# prefer to take ssm parameter, for testing 
variable "username" {
  sensitive = true
  default   = ""
}

variable "password" {
  sensitive = true
  default   = ""
}


variable "private_zone" {
  default = "dev.logistics"
}