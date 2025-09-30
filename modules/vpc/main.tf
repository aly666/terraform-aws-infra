data "aws_availability_zones" "available" {}

resource "aws_vpc" "this" {
  cidr_block           = var.cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = var.name }
}

resource "aws_subnet" "public" {
  for_each = {for idx, cidr in var.public_subnets: idx => cidr}

  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value
  map_public_ip_on_launch = true
  availability_zone       = length(var.azs) > 0 ? element(var.azs, each.key) : element(data.aws_availability_zones.available.names, each.key)

  tags = { Name = "${var.name}-public-${each.key}" }
}

resource "aws_subnet" "private" {
  for_each = {for idx, cidr in var.private_subnets: idx => cidr}

  vpc_id            = aws_vpc.this.id
  cidr_block        = each.value
  availability_zone = length(var.azs) > 0 ? element(var.azs, each.key) : element(data.aws_availability_zones.available.names, each.key)

  tags = { Name = "${var.name}-private-${each.key}" }
}

# Output langsung di main.tf
output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnets" {
  value = [for s in aws_subnet.public: s.id]
}

output "private_subnets" {
  value = [for s in aws_subnet.private: s.id]
}
