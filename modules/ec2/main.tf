resource "aws_instance" "ec2_instance" {
  ami           = var.ami
  instance_type = var.instance_type
  availability_zone =var.availability_zone
  subnet_id     =var.subnet_id
  count         =var.ec2_count

  tags = {
    Name = "HelloWorld"
  }
}