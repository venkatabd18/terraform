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
  description = "description"
}

variable "instance_name" {
  type        = list
  default     = ["mysql", "banckend", "frontend"]
  description = "description"
}

