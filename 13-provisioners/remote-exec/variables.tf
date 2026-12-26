variable instance_type {
  type        = string
  default     = "t3.micro"  
}

variable comman_tags {
  type        = map
  default     = {
    project = "expense"
    environment = "dev"
    terraform = "true"
  }  
}

