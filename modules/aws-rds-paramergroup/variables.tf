variable "project" {}
variable "environment" {}
variable "db_name" {}
variable "engine_family" { default = "postgres17" }
variable "parameters" {
  type = list(object({
    name         = string
    value        = string
    apply_method = optional(string, "pending-reboot")
  }))
}