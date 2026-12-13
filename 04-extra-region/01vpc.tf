#############################################################
# ireland
#############################################################
## ireland Hub VPC
module "ireland_hub_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  providers = {
    aws = aws.ireland-provider
  }

  name                             = var.ireland.hub_vpc.name
  region                           = var.ireland.region
  cidr                             = var.ireland.hub_vpc.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.ireland_azs.names
  intra_subnets      = var.ireland.hub_vpc.private_subnets_cidr
  intra_subnet_names = var.ireland.hub_vpc.private_subnets_names
  intra_subnet_tags  = var.ireland.tags

  tags = var.ireland.tags
}


## ireland Spoke1 VPC
module "ireland_spoke1_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  providers = {
    aws = aws.ireland-provider
  }

  name                             = var.ireland.spoke_vpc1.name
  region                           = var.ireland.region
  cidr                             = var.ireland.spoke_vpc1.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.ireland_azs.names
  intra_subnets      = var.ireland.spoke_vpc1.private_subnets_cidr
  intra_subnet_names = var.ireland.spoke_vpc1.private_subnets_names
  intra_subnet_tags  = var.ireland.tags

  tags = var.ireland.tags
}


## ireland Spoke2 VPC
module "ireland_spoke2_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  providers = {
    aws = aws.ireland-provider
  }

  name                             = var.ireland.spoke_vpc2.name
  region                           = var.ireland.region
  cidr                             = var.ireland.spoke_vpc2.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.ireland_azs.names
  intra_subnets      = var.ireland.spoke_vpc2.private_subnets_cidr
  intra_subnet_names = var.ireland.spoke_vpc2.private_subnets_names
  intra_subnet_tags  = var.ireland.tags

  tags = var.ireland.tags
}
