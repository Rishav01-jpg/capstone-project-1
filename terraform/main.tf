terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

data "aws_ami" "ubuntu_2404" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_key_pair" "easypay_kp" {
  key_name   = "easypay-lab-key"
  public_key = file("~/.ssh/easypay_key.pub")
}

resource "aws_security_group" "easypay_sg" {
  name        = "easypay-ha-sg"
  description = "Allow SSH and HTTP for EasyPay HA cluster"
  vpc_id      = "vpc-0929a739fc7116d08"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "easypay_nodes" {
  count                  = 1
  ami                    = data.aws_ami.ubuntu_2404.id
  instance_type          = "t2.micro"
  subnet_id              = "subnet-0bd5fba60da003d3d"
  vpc_security_group_ids = [aws_security_group.easypay_sg.id]
  key_name               = aws_key_pair.easypay_kp.key_name

  tags = {
    Name = "easypay-node-${count.index + 1}"
  }
}

resource "aws_eip" "easypay_eip" {
  instance = aws_instance.easypay_nodes[0].id
  domain   = "vpc"

  tags = {
    Name = "easypay-elastic-ip"
  }
}

resource "aws_lb" "easypay_alb" {
  name               = "easypay-ha-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.easypay_sg.id]
  subnets = [
    "subnet-0bd5fba60da003d3d",
    "subnet-0ca373e25191dac08"
  ]

  tags = {
    Name = "easypay-ha-alb"
  }
}

output "elastic_ip" {
  value = aws_eip.easypay_eip.public_ip
}

output "alb_dns_name" {
  value = aws_lb.easypay_alb.dns_name
}
