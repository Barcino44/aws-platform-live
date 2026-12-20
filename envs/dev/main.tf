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

data "aws_caller_identity" "current" {}

module "eks_r1" {
  source = "../../../tf-modules/eks"

  cluster_name    = "eks-dev-r1"
  cluster_version = var.cluster_version

  vpc_id     = module.vpc_r1.vpc_id
  subnet_ids = module.vpc_r1.private_subnet_ids

  public_access_cidrs  = ["${var.my_ip}/32"]
  admin_principal_arns = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/Barcino"]

  node_instance_types = ["m7i-flex.large"]
  node_min_size       = 1
  node_max_size       = 2
  node_desired_size   = 1

  tags = local.tags
}

output "r1_kubeconfig_command" {
  value = module.eks_r1.kubeconfig_command
}