resource "aws_instance" "app_server_1" {

  ami                = var.ami
  instance_type      = var.instance_type
  key_name           = var.key_name
  subnet_id          = aws_subnet.subnet_1.id
  vpc_security_group_ids = [aws_security_group.sg_1.id]

  tags = {
    Name = "app_server_1"
  }
}

resource "aws_instance" "app_server_2" {
  ami                = var.ami
  instance_type      = var.instance_type
  key_name           = var.key_name
  subnet_id          = aws_subnet.subnet_1.id
  vpc_security_group_ids = [aws_security_group.sg_1.id]

  tags = {
    Name = "app_server_2"
  }
}

resource "aws_instance" "db_server" {
  ami                = var.ami
  instance_type      = var.instance_type
  key_name           = var.key_name
  subnet_id          = aws_subnet.subnet_1.id
  vpc_security_group_ids = [aws_security_group.sg_1.id]

  tags = {
    Name = "db_server"
  }
}
