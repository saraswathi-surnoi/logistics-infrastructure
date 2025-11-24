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

variable "components" {
  default = [
    "user","apigateway","servicediscovery"
  ]
}

variable "image_tag_mutability" {
  default = "MUTABLE"
}

