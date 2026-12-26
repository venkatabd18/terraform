resource "aws_instance" "terraform" {
    ami = data.aws_ami.joindevops.id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.allow_ssh.id]
    connection {
        type = "ssh"
        user = "ec2-user"
        password = "DevOps321"
        host = self.public_ip
    }
    provisioner "remote-exec" {
        inline = [
            "sudo dnf install nginx -y",
            "sudo systemctl start nginx",
            "sudo systemctl enable nginx"
        ]
    }
    provisioner "remote-exec" {
        when = destroy
        inline = [
            "sudo systemctl stop nginx"
        ]
    }
    tags = merge(
        var.comman_tags,
        {
            Name = "terraform"
        }
    )
}

resource "aws_security_group" "allow_ssh" {
    name = "allow_ssh"
    description = "open port 22 for ssh connection"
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
    tags = {
        Name = "remote_ssh_sg"
    }
}