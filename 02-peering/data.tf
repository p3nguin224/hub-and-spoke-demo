data "terraform_remote_state" "vpc" {
  backend = "local"

  config = {
    path = "../01-vpc/terraform.tfstate"
  }
}

data "aws_caller_identity" "irl_account_id" {
  provider = aws.ireland-provider
}
