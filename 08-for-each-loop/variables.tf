variable "ami_id" {
  type        = string
  default     = "ami-0055977a6e828a4f4"  
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "env" {
  type        = string
  default     = "dev"
}

variable "instance_name" {
  type        = map
  default = {
    mysql = "t3.small"
    banckend = "t3.micro"
    frontend = "t3.micro"
  }
}

