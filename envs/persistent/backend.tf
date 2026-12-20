terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = { 
        source = "hashicorp/aws"
        version = "~> 5.0" 
        }
  }
  backend "s3" {
    bucket       = "tfstate-barcino44-927678862510"
    key          = "persistent/terraform.tfstate"
    region       = "us-east-2"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "us-east-2"
}