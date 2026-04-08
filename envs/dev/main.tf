provider "aws" {
  region  = "ap-southeast-1"
  profile = "terraform"
}

module "network" {
  source = "../../modules/network"

  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
}

module "ec2" {

  source = "../../modules/ec2"

  subnet_id = module.network.public_subnet_id

  security_group_id = module.network.security_group_id

  key_name = var.key_name
}

