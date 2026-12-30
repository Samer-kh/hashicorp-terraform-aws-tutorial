provider "aws" {
  region  = "eu-west-1"
  profile = "IamTerraformUser"
}

resource "random_pet" "name" {

}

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

resource "aws_instance" "app_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = lookup(var.instance_config[each.key], "instance_type", "t2.nano") == "t2.micro" ? "t2.nano" : "t2.large"
  for_each               = var.instance_config
  vpc_security_group_ids = [aws_security_group.sg-group.id]
  tags                   = var.tags
  user_data              = templatefile("./utils/create_folder.ksh", { FOLDER_NAME : var.folder_name })
  depends_on             = [aws_s3_bucket.my-static-site-bucket]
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

resource "aws_s3_bucket" "my-static-site-bucket" {
  bucket = local.bucket_name
  tags   = merge(var.tags, local.required_tags)
}

resource "aws_s3_bucket_public_access_block" "bucket_access" {
  bucket                  = aws_s3_bucket.my-static-site-bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

