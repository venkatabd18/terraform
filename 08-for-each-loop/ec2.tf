resource "aws_instance" "expense" {
    for_each = var.instance_name
    ami = var.ami_id
    instance_type = each.value
    tags = {
        Name = each.key
    }
}