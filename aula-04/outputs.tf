output "vpc_id" {
  description = "ID da VPC"
  value       = aws_vpc.technova.id
}

output "public_subnet_ids" {
  description = "IDs das subnets publicas"
  value = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]
}

output "private_subnet_ids" {
  description = "IDs das subnets privadas"
  value = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]
}

output "api_security_group_id" {
  description = "ID do Security Group da API"
  value       = aws_security_group.api.id
}

output "db_security_group_id" {
  description = "ID do Security Group do banco"
  value       = aws_security_group.database.id
}

output "ec2_public_ip" {
  description = "IP publico da EC2"
  value       = aws_instance.api.public_ip
}

output "api_url" {
  description = "URL da API"
  value       = "http://${aws_instance.api.public_ip}:3000"
}

output "ssh_command" {
  description = "Comando SSH"
  value       = "ssh -i ${var.private_key_path} ec2-user@${aws_instance.api.public_ip}"
}

output "availability_zones" {
  description = "Availability Zones utilizadas"
  value = [
    data.aws_availability_zones.available.names[0],
    data.aws_availability_zones.available.names[1]
  ]
}
