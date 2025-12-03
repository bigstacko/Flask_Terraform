provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"
  cidr   = "12.0.0.0/16"
}
module "security" {
  source           = "./modules/security"
  vpc_id           = module.vpc.vpc_id
  public_key_path  = var.public_key_path
}
module "compute" {
  source = "./modules/compute"
  subnet_id = module.vpc.public_subnet_id
  security_group = module.security.sg_id
  key_name = module.security.key_name
  private_key_path = var.private_key_path
}
