resource "aws_key_pair" "kind_key" {
  key_name   = "my-key"
  public_key = file("deploy.pub")
}

resource "aws_default_vpc" "main" {
  tags = {
    Name = "default"
  }
}
# Fetch all subnets belonging to the default VPC
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [aws_default_vpc.main.id]
  }
}

resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic"
  vpc_id      = aws_default_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "kind-instance"
  key_name               = aws_key_pair.kind_key.key_name

  instance_type = "t3.micro"
  root_block_device = {
    volume_size = var.aws_storage_set
    volume_type = "gp3"
  }
  ami = var.My_ami_id
  monitoring    = true
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}