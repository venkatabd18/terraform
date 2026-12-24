output "public_ip" {
  value       = aws_instance.terraform.public_ip
  sensitive   = "false"
  description = "This is public ip of terraform instance"
}

output "instance_id" {
  value       = aws_instance.terraform.id
  sensitive   = false
}

output "state" {
  value       = aws_instance.terraform.instance_state
  sensitive   = false
}

