terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "isa-sso-desa"
}


# --- NETWORK ---
module "network" {
  source              = "./modules/network"

  region              = var.region
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  environment         = var.environment
}

# --- CHECKPOINT FIREWALL ---
module "checkpoint_fw" {
  source            = "./modules/checkpoint-fw"

  ami_id            = var.cp_ami_id
  instance_type     = var.cp_instance_type
  key_name          = var.key_name
  vpc_id            = module.network.vpc_id
  subnet_mgmt_id    = module.network.public_subnet_id
  subnet_gw_id      = module.network.private_subnet_id
  environment       = var.environment
}
