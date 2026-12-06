terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


provider "aws" {
  # ap-southeast-1 as default
  region  = var.aws_region
  profile = var.aws_profile
}

provider "aws" {
  alias   = "tokyo-region"
  region  = var.aws_region_1
  profile = var.aws_profile
}

provider "aws" {
  alias   = "ireland-region"
  region  = var.aws_region_2
  profile = var.aws_profile
}
