resource "aws_instance" "terraform" {
    ami = var.ami_id
    instance_type = var.env == "dev" ? "t3.micro" : "t3.small"
    vpc_security_group_ids = [aws_security_group.tg_sg.id]
    tags = merge(
        var.common_tags,
        {
            Name = "exp_terraform"
        }
    )
}

resource "aws_security_group" "tg_sg" {
    name = "allow_tg"
    description = "sg created for terraform"
    egress {
        from_port        = 0
        to_port          = 0
        protocol         = "-1"
        cidr_blocks      = ["0.0.0.0/0"]
    }
    ingress {
        from_port        = 22
        to_port          = 22
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
    }
    tags = merge(
        var.common_tags,
        {
            Name = "terraform_sg"
        }
    )
}