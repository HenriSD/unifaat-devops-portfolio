resource "tls_private_key" "technova" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_sensitive_file" "private_key" {
  filename        = var.private_key_path
  content         = tls_private_key.technova.private_key_openssh
  file_permission = "0600"
}

resource "aws_key_pair" "technova" {
  key_name   = var.key_name
  public_key = tls_private_key.technova.public_key_openssh

  tags = {
    Name = "technova-key"
  }
}

resource "aws_instance" "api" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public_a.id
  vpc_security_group_ids      = [aws_security_group.api.id]
  key_name                    = aws_key_pair.technova.key_name
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true

  user_data = file("${path.module}/user-data.sh")

  user_data_replace_on_change = true

  tags = {
    Name = "technova-api-ec2"
  }

  depends_on = [
    aws_iam_role_policy_attachment.s3_read_only,
    aws_route_table_association.public_a
  ]
}
