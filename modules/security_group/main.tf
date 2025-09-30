locals {
  # semua objek punya atribut sama: from_port, to_port, protocol, cidr_blocks, security_groups
  web_ingress_rules = [
    { from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = var.ssh_allowed_cidrs, security_groups = [] },
    { from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"], security_groups = [] },
    { from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"], security_groups = [] }
  ]

  db_ingress_rules = [
    { from_port = 3306, to_port = 3306, protocol = "tcp", cidr_blocks = [], security_groups = [var.web_sg_id] }
  ]

  ingress_rules = var.type == "web" ? local.web_ingress_rules : local.db_ingress_rules
}

resource "aws_security_group" "this" {
  name        = var.name
  description = var.type == "web" ? "Allow HTTP/HTTPS/SSH" : "Allow MySQL from web only"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = local.ingress_rules
    content {
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      cidr_blocks     = ingress.value.cidr_blocks
      security_groups = ingress.value.security_groups
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.name
  }
}

# Output SG ID
output "sg_id" {
  value = aws_security_group.this.id
}