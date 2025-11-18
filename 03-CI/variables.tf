variable "ami_id" {
  default = ""
}

variable "instance_type" {
  default = "t3a.medium"
}

variable "vpc_security_group_ids" {
  default = ["sg-034072cc6c5142850"]
}

variable "subnet_id" {
  default = "subnet-0fb6223e317ab893d"
}
variable "project" {
  default = "logistics-mot"
}

variable "environment" {
  default = "jenkins"
}

variable "master_component" {
  default = "master"
}

variable "master_tags" {
  default = {
    component  = "master",
    created    = "royal-1158",
    maintained = "devops-team"
  }
}

variable "banckend_node_1_component" {
  default = "banckend-node-1"
}

variable "node_tags" {
  default = {
    component  = "node",
    created    = "royal-1158",
    maintained = "devops-team"
  }
}


variable "common_tags" {
  default = {}
}

variable "volume_size" {
  default = 80 #20GB default
}

variable "jenkins_master_script_file" {
  default = "scripts/jekins-master.sh"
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