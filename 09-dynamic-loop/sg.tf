resource "aws_security_group" "sg_dynamic" {
    name = "dyanmic_sg"
    description = "created to test the bynamic loop"
    egress {
      from_port        = 0
      to_port          = 0
      protocol         = "tcp"
      cidr_blocks      = ["0.0.0.0/0"]
    }
    dynamic "ingress" {
        for_each = var.ingress_rules
        content {
            from_port = ingress.value["from_port"]
            to_port = ingress.value["to_port"]
            protocol = ingress.value["protocol"]
            cidr_blocks = ingress.value["cidr_blocks"]
        }
    }
    tags = {
        Name = "dynamic_sg"
    }
}