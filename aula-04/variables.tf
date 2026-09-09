variable "student_name" {
  description = "Nome completo do aluno"
  type        = string
}

variable "student_ra" {
  description = "RA do aluno"
  type        = string
}

variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "Nome do Key Pair"
  type        = string
  default     = "technova-key"
}

variable "private_key_path" {
  description = "Caminho onde a chave privada será salva"
  type        = string
  default     = "technova-key.pem"
}