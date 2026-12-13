
provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "aws" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = var.subnet_id

  tags = {
    Name = "EC2_terraform"
  }
}
