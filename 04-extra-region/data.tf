data "terraform_remote_state" "vpc" {
  backend = "local"

  config = {
    path = "../01-vpc/terraform.tfstate"
  }
}


data "aws_availability_zones" "ireland_azs" {
  provider = aws.ireland-provider
  state    = "available"
  region   = var.ireland.region
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}
