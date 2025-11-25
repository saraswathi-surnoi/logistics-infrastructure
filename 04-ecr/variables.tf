variable "ami_id" {
  default = ""
}

variable "project" {
  default = "logistics-mot"
}

variable "environment" {
  default = "dev"
}

variable "key_name" {
  default = "logistics-mot-kp"
}

variable "file_name" {
  default = "/home/ubuntu/.ssh/logistics-mot-kp.pem"
}

variable "components" {
  default = [
    "service-apigateway", "service-discovery", "user", "manufacturer", "manufacturer", "shipment", "documents", "transporter", "payment", "quotations", "driver", "notification"
  ]
}

variable "image_tag_mutability" {
  default = "MUTABLE"
}

