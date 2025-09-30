variable "name" {
  type        = string
  description = "Nama Security Group"
}

variable "vpc_id" {
  type        = string
  description = "ID VPC tempat SG dibuat"
}

variable "type" {
  type        = string
  description = "Tipe Security Group: 'web' atau 'db'"
  default     = "web"
}

variable "ssh_allowed_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "web_sg_id" {
  type    = string
  default = ""
}