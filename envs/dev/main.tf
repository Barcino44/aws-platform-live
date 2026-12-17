data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, 2)
  tags = {
    Project   = "aws-platform"
    ManagedBy = "terraform"
  }
}

module "vpc_r1" {
  source = "../../../tf-modules/vpc"

  name         = "eks-dev-r1"
  cluster_name = "eks-dev-r1"
  cidr         = "10.0.0.0/16"
  azs          = local.azs

  public_subnets  = ["10.0.0.0/24", "10.0.1.0/24"]
  private_subnets = ["10.0.16.0/20", "10.0.32.0/20"]

  tags = local.tags
}

output "r1_vpc_id" {
  value = module.vpc_r1.vpc_id
}