resource "aws_security_group" "terraform_sg" {
    name = "terrafor_sg"
    description = "created for terraform"
    egress {
        from_port        = 22
        to_port          = 22
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
        
    }
    ingress {
        from_port        = 22
        to_port          = 22
        protocol         = "tcp"
        cidr_blocks      = ["0.0.0.0/0"]
        
    }
    tags = {
        Name = "Terraform_sg"
    }
}