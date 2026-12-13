data "aws_availability_zones" "singpore_azs" {
  state  = "available"
  region = var.singapore.region
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

data "aws_availability_zones" "tokyo_azs" {
  provider = aws.tokyo-provider
  state    = "available"
  region   = var.tokyo.region
  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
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



