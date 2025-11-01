provider "aws" {
  region = var.region
}

resource "aws_security_group" "default" {
  count       = length(var.vpc_security_group_ids) == 0 ? 1 : 0
  name        = "${var.name}-sg"
  description = "Allow SSH inbound"

  ingress {
    from_port   = 22
    to_port     = 22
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

locals {
  sg_ids = length(var.vpc_security_group_ids) == 0 ? [aws_security_group.default[0].id] : var.vpc_security_group_ids
}

data "aws_ssm_parameter" "ami" {
  count = var.ami == "" ? 1 : 0
  name  = "/aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2"
}

resource "aws_instance" "this" {
  ami           = var.ami != "" ? var.ami : data.aws_ssm_parameter.ami[0].value
  instance_type = var.instance_type
  key_name      = var.key_name != "" ? var.key_name : null
  vpc_security_group_ids = local.sg_ids

  tags = {
    Name = var.name
  }
}
