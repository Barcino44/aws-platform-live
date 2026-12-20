locals {
    tags = {
    Project   = "aws-platform"
    ManagedBy = "terraform"
    layer     = "persistent"
    }
}

module "ecr" {
  source = "../../../tf-modules/ecr"

  repository_names = ["miapp-backend", "miapp-frontend"]
  tags             = local.tags
}

output "ecr_repository_urls" {
  value = module.ecr.repository_urls
}