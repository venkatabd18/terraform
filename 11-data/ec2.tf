resource "aws_instance" "ds_in" {
    ami = data.aws_ami.joindevops.id
    instance_type = var.instance_type
    tags = merge(
        var.common_tags,
        {
            Name = "data_inst"
        }
    )
}