resource "aws_instance" "expense" {
    for_each = var.instance_names
    ami = var.ami_id
    instance_type = each.value
    vpc_security_group_ids = [aws_security_group.expense.id]
    tags = merge(
        var.common_tags,
        {
            Name = each.key
        }
    )
}

resource "aws_security_group" "expense" {
    name = "expense_sg"
    description = "created for expense"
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
    for_each = aws_instance.expense
    zone_id = var.zone_id
    name = each.key == "frontend" ? var.domain_name : "${each.key}.${var.domain_name}"
    type = "A"
    ttl = 1
    records = each.key == "frontend" ? [each.value.public_ip] : [each.value.private_ip]
    allow_overwrite = true
}