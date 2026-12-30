data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "zone-type"
    values = ["availability-zone"]
  }
}

data "aws_ec2_instance_type" "type" {
  instance_type = var.instance_type
}

resource "aws_instance" "app_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  for_each               = var.instance_config
  vpc_security_group_ids = [aws_security_group.sg-group.id]
  tags                   = var.tags
  user_data              = templatefile(var.script_path, { FOLDER_NAME : var.folder_name })

  lifecycle {
    precondition {
      condition     = var.instance_type == "t2.micro"
      error_message = "Type is not supported for ec2 instance"
    }
    postcondition {
      condition     = self.instance_state == "running"
      error_message = "The instance is running "
    }
  }
}

resource "aws_security_group" "sg-group" {
  name        = "web-sg"
  description = "security group to allow public access to the EC2 instance"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}