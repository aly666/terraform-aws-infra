terraform {
  required_version = ">= 1.3.0"
  required_providers { aws = { source="hashicorp/aws", version="~> 6.0" } }
}

provider "aws" {
  region = "ap-southeast-1"
}

module "vpc" {
  source          = "./modules/vpc"
  name            = var.vpc_name
  cidr            = var.cidr_block
  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "security_group_web" {
  source            = "./modules/security_group"
  name              = "web-sg"
  vpc_id            = module.vpc.vpc_id
  type              = "web"
  ssh_allowed_cidrs = ["0.0.0.0/0"]
}

module "security_group_db" {
  source    = "./modules/security_group"
  name      = "db-sg"
  vpc_id    = module.vpc.vpc_id
  type      = "db"
  web_sg_id = module.security_group_web.sg_id
}

module "ec2_web" {
  source             = "./modules/ec2_instance"
  name               = "web-instance"
  subnet_id          = element(module.vpc.public_subnets, 0)
  security_group_ids = [module.security_group_web.sg_id]
  ami                = "ami-0c2b8ca1dad447f8a"
  instance_type      = "t3.micro"
  key_name           = var.key_name
}

module "ec2_db" {
  source             = "./modules/ec2_instance"
  name               = "db-instance"
  subnet_id          = element(module.vpc.private_subnets, 0)
  security_group_ids = [module.security_group_db.sg_id]
  ami                = "ami-0c2b8ca1dad447f8a"
  instance_type      = "t3.micro"
  key_name           = var.key_name
}

module "database" {
  source             = "./modules/database"
  db_name            = var.db_name
  db_engine          = var.db_engine
  instance_class     = var.instance_class
  allocated_storage  = var.allocated_storage
  db_username        = var.db_username
  db_password        = var.db_password
  subnet_ids         = module.vpc.private_subnets
  vpc_id             = module.vpc.vpc_id
  security_group_ids = [module.security_group_db.sg_id]
}
