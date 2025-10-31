# user db
resource "aws_db_parameter_group" "user_db_postgres_custom" {
  name        = "logistics-mot-custom-user-db-postgres-params"
  family      = "postgres17"
  description = "Custom PostgreSQL parameters for Logistics"

  # Session and transaction safety
  parameter {
    name         = "idle_in_transaction_session_timeout"
    value        = "600000"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "statement_timeout"
    value        = "600000"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "max_connections"
    value        = "300"
    apply_method = "pending-reboot"
  }

  # Logs all statements (you can change to 'ddl' if logs are too big)
  parameter {
    name         = "log_statement"
    value        = "all"
    apply_method = "pending-reboot"
  }

  # Log queries slower than 2 seconds
  parameter {
    name         = "log_min_duration_statement"
    value        = "2000"
    apply_method = "pending-reboot"
  }

  # Log connections & disconnections (track user login/logout)
  parameter {
    name         = "log_connections"
    value        = "1"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "log_disconnections"
    value        = "1"
    apply_method = "pending-reboot"
  }

  # Log checkpoints and autovacuum
  parameter {
    name         = "log_checkpoints"
    value        = "1"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "log_autovacuum_min_duration"
    value        = "0"
    apply_method = "pending-reboot"
  }

  # Log lock waits (helps track blocking queries by users)
  parameter {
    name         = "log_lock_waits"
    value        = "1"
    apply_method = "pending-reboot"
  }

  # Add user info in logs
  parameter {
    name         = "log_line_prefix"
    value        = "%t:%r:%u@%d:[%p]:"
    apply_method = "pending-reboot"
  }
}

# manufacturer db
resource "aws_db_parameter_group" "manufacturer_db_postgres_custom" {
  name        = "logistics-mot-custom-manufacturer-db-postgres-params"
  family      = "postgres17"
  description = "Custom PostgreSQL parameters for Logistics"

  # Session and transaction safety
  parameter {
    name         = "idle_in_transaction_session_timeout"
    value        = "600000"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "statement_timeout"
    value        = "600000"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "max_connections"
    value        = "300"
    apply_method = "pending-reboot"
  }

  # Logs all statements (you can change to 'ddl' if logs are too big)
  parameter {
    name         = "log_statement"
    value        = "all"
    apply_method = "pending-reboot"
  }

  # Log queries slower than 2 seconds
  parameter {
    name         = "log_min_duration_statement"
    value        = "2000"
    apply_method = "pending-reboot"
  }

  # Log connections & disconnections (track user login/logout)
  parameter {
    name         = "log_connections"
    value        = "1"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "log_disconnections"
    value        = "1"
    apply_method = "pending-reboot"
  }

  # Log checkpoints and autovacuum
  parameter {
    name         = "log_checkpoints"
    value        = "1"
    apply_method = "pending-reboot"
  }

  parameter {
    name         = "log_autovacuum_min_duration"
    value        = "0"
    apply_method = "pending-reboot"
  }

  # Log lock waits (helps track blocking queries by users)
  parameter {
    name         = "log_lock_waits"
    value        = "1"
    apply_method = "pending-reboot"
  }

  # Add user info in logs
  parameter {
    name         = "log_line_prefix"
    value        = "%t:%r:%u@%d:[%p]:"
    apply_method = "pending-reboot"
  }
}