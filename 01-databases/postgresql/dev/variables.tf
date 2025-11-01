variable "project" {
  default = "logistics-mot"
}

variable "environment" {
  default = "dev"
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

variable "database_ingress_cidrs" {
  description = "CIDR blocks allowed to connect to the database"
  type        = list(string)
  # default     = ["0.0.0.0/0"]
  default     = ["192.168.0.0/20","10.0.0.0/16"]
  # default     = ["192.168.0.0/20", "10.0.32.0/20", "10.0.48.0/20"]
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

variable "private_zone" {
  default = "dev.logistics"
}