variable "common_tags" {
  type = map
  default = {
    project = "expense"
    environment = "dev"
    terraform = "true"
  }
}