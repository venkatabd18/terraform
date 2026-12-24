resource "aws_instance" "expense" {
    count = length(var.instance_name)
    ami = var.ami_id
    instance_type = var.env == "dev" ? "t3.micro" : "t3.small"
    tags = {
        Name = var.instance_name[count.index]
    }
}