provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "my_sg" {
  name = "github-terraform-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "my_ec2" {
  ami           = "ami-03f4878755434977f"
  instance_type = "t2.micro"
  key_name      = "cli-key"

  vpc_security_group_ids = [aws_security_group.my_sg.id]

  tags = {
    Name = "GitHub-Terraform-EC2"
  }
}
