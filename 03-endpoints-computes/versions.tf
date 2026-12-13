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
  region  = var.singapore.region
  profile = var.singapore.aws_profile
}

provider "aws" {
  alias   = "tokyo-provider"
  region  = var.tokyo.region
  profile = var.tokyo.aws_profile
}

provider "aws" {
  # different aws account profile
  alias   = "ireland-provider"
  region  = var.ireland.region
  profile = var.ireland.aws_profile
}

