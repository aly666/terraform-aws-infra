variable "name" {
  type        = string
  description = "Nama VPC"
}

variable "cidr" {
  type        = string
  description = "CIDR block untuk VPC"
}

variable "public_subnets" {
  type        = list(string)
  description = "List CIDR untuk public subnet"
}

variable "private_subnets" {
  type        = list(string)
  description = "List CIDR untuk private subnet"
}

variable "azs" {
  type        = list(string)
  description = "Optional list of AZs"
  default     = []
}
