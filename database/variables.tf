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

variable "common_user_parameters" {
    default = [
        { name = "idle_in_transaction_session_timeout", value = "600000" },
        { name = "statement_timeout", value = "600000" },
        { name = "max_connections", value = "300" },
        { name = "log_statement", value = "all" },
        { name = "log_min_duration_statement", value = "2000" },
        { name = "log_connections", value = "1" },
        { name = "log_disconnections", value = "1" },
        { name = "log_checkpoints", value = "1" },
        { name = "log_autovacuum_min_duration", value = "0" },
        { name = "log_lock_waits", value = "1" },
        { name = "log_line_prefix", value = "%t:%r:%u@%d:[%p]:" }
    ]
}


variable "monitoring_interval" {
  default = 0
}

variable "monitoring_role_arn" {
  default = null
}

variable "multi_az" {
  default = false
}

variable "service" {
  default = "user"
}