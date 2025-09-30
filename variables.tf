# ------------------------------
# VPC
# ------------------------------
variable "vpc_name" {
  description = "Nama VPC"
  type        = string
  default     = "my-vpc"
}

variable "cidr_block" {
  description = "CIDR block untuk VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Daftar Availability Zone untuk subnet. Jika kosong, module VPC hybrid akan pakai AZ default dari AWS"
  type        = list(string)
  default     = []
}

variable "public_subnets" {
  description = "Daftar CIDR block untuk subnet publik"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets" {
  description = "Daftar CIDR block untuk subnet privat"
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}

# ------------------------------
# EC2
# ------------------------------
variable "key_name" {
  description = "Key pair untuk EC2"
  type        = string
}

# ------------------------------
# Database
# ------------------------------
variable "db_name" {
  description = "Nama database"
  type        = string
  default     = "mydatabase"
}

variable "db_engine" {
  description = "Engine database (misal: mysql, postgres)"
  type        = string
  default     = "mysql"
}

variable "instance_class" {
  description = "Tipe instance database (misal: db.t3.micro)"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Jumlah storage database (GB)"
  type        = number
  default     = 20
}

variable "db_username" {
  description = "Username untuk database"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Password untuk database"
  type        = string
  sensitive   = true
  default     = "P@ssw0rd123"
}
