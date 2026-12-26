resource "aws_instance" "terraform" {
    ami = local.ami_id
    instance_type = local.instance_type
    provisioner "local-exec" {
        command = "echo ${self.public_ip} > public_ip.txt"
    }
    tags = merge(
        var.common_tags,
        {
            Name = "terraform-local"
        }
    )
}