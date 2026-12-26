resource "aws_instance" "tf_local" {
    ami = local.ami_id
    instance_type = local.instance_type
    tags = merge(
        var.common_tags,
        {
            Name = "tf_local"
        }
    )
}