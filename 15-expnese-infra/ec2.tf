resource "aws_instance" "expense" {
    count = length(var.instance_names)
    ami = var.ami_id
    instance_type = var.environment == "dev" ? "t3.micro" : "t3.nano"
    vpc_security_group_ids = [aws_security_group.expense_sg.id]
    tags = merge(
        var.common_tags,
        {
            Name = var.instance_names[count.index]
        }
    )
}

resource "aws_security_group" "expense_sg" {
    name = "expense_sg"
    description = "sg created for expense project"
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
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
    tags = merge(
        var.common_tags,
        {
            Name = "expense_sg"
        }
    )
}

resource "aws_route53_record" "expense" {
    count = length(var.instance_names)
    zone_id = var.zone_id
    name = var.instance_names[count.index] == "frontend" ? var.domain_name : "${var.instance_names[count.index]}.${var.domain_name}" 
    type = "A"
    ttl = 1
    records = var.instance_names[count.index] == "frontend" ? [aws_instance.expense[count.index].public_ip] : [aws_instance.expense[count.index].private_ip]
    allow_overwrite = true
}

