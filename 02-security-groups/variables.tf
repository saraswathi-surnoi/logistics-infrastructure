variable "project" {
  default = "logistics-mot"
}

variable "environment" {
  default = "dev"
}


variable "sg_tags" {
  default = {
    component  = "jenkins",
    created    = "royal-1158",
    maintained = "devops-team"
  }
}

variable "jenkins_master_ports" {
  default = [22, 8080, 80]
}

variable "jenkins_node_ports" {
  default = [22]
}

variable "sonarqube_ports" {
  default = [9000, 22, 2375]
}

variable "jenkins_nginx_ports" {
  default = [22, 80, 8080, 443]
}

variable "jenkins_ingress_cidrs" {
  description = "CIDR blocks allowed to connect to the database"
  type        = list(string)
  default     = ["192.168.0.0/20", "10.0.0.0/16"]
}
variable "jenkins_nginx_ingress_cidrs" {
  description = "CIDR blocks allowed to connect to the database"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "jenkins_mobSF_ports" {
  default = [22, 80, 8000, 443]
}

variable "jenkins_mobSF_ingress_cidrs" {
  description = "CIDR blocks allowed to connect to the database"
  type        = list(string)
  default     = ["192.168.0.0/20", "10.0.0.0/16"]
}