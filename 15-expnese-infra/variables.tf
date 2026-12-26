variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"  
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
}

variable environment {
    default = "dev"
}

variable common_tags {
    default = {
        project = "expense"
        terraform = "true"
    }
}

variable instance_names {
    default = ["mysql", "backend", "frontend"]
}

variable ingress_rules {
  type        = list
  default     = [
    {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh"
    },
    {
        from_port = 80
        to_port =80
        protocol ="tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "http"
    }
  ]  
}

variable zone_id {
    default = "Z0315695108KGJL0BAX98"
}

variable domain_name {
    default = "venra.online"
}