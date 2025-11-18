variable "ami_id" {
  default = ""
}

variable "project" {
  default = "logistics-mot"
}

variable "environment" {
  default = "jenkins"
}

variable "key_name" {
  default = "logistics-mot-kp"
}

variable "file_name" {
  default = "/home/ubuntu/.ssh/logistics-mot-kp.pem"
}

variable "jenkins_record_name" {
  default = "jenkins"
}

variable "jenkins_master_records_type" {
  default = "A"
}

variable "jenkins_master_records_ttl" {
  default = 300
}

variable "private_zone" {
  default = "logistics.com"
}