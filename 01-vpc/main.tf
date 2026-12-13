#############################################################
# Singapore
#############################################################
## Singapore Hub VPC
module "singapore_hub_vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name                             = var.singapore.hub_vpc.name
  region                           = var.singapore.region
  cidr                             = var.singapore.hub_vpc.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.singpore_azs.names
  intra_subnets      = var.singapore.hub_vpc.private_subnets_cidr
  intra_subnet_names = var.singapore.hub_vpc.private_subnets_names
  intra_subnet_tags  = var.singapore.tags

  tags = var.singapore.tags
}


## Singapore Spoke1 VPC
module "singapore_spoke1_vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name                             = var.singapore.spoke_vpc1.name
  region                           = var.singapore.region
  cidr                             = var.singapore.spoke_vpc1.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.singpore_azs.names
  intra_subnets      = var.singapore.spoke_vpc1.private_subnets_cidr
  intra_subnet_names = var.singapore.spoke_vpc1.private_subnets_names
  intra_subnet_tags  = var.singapore.tags

  tags = var.singapore.tags
}


## Singapore Spoke2 VPC
module "singapore_spoke2_vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name                             = var.singapore.spoke_vpc2.name
  region                           = var.singapore.region
  cidr                             = var.singapore.spoke_vpc2.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.singpore_azs.names
  intra_subnets      = var.singapore.spoke_vpc2.private_subnets_cidr
  intra_subnet_names = var.singapore.spoke_vpc2.private_subnets_names
  intra_subnet_tags  = var.singapore.tags

  tags = var.singapore.tags
}



#############################################################
# Japan
#############################################################
## Japan Hub VPC
module "tokyo_hub_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  providers = {
    aws = aws.tokyo-provider
  }

  name                             = var.tokyo.hub_vpc.name
  region                           = var.tokyo.region
  cidr                             = var.tokyo.hub_vpc.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.tokyo_azs.names
  intra_subnets      = var.tokyo.hub_vpc.private_subnets_cidr
  intra_subnet_names = var.tokyo.hub_vpc.private_subnets_names
  intra_subnet_tags  = var.tokyo.tags

  tags = var.tokyo.tags
}


## Japan Spoke1 VPC
module "tokyo_spoke1_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  providers = {
    aws = aws.tokyo-provider
  }

  name                             = var.tokyo.spoke_vpc1.name
  region                           = var.tokyo.region
  cidr                             = var.tokyo.spoke_vpc1.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.tokyo_azs.names
  intra_subnets      = var.tokyo.spoke_vpc1.private_subnets_cidr
  intra_subnet_names = var.tokyo.spoke_vpc1.private_subnets_names
  intra_subnet_tags  = var.tokyo.tags

  tags = var.tokyo.tags
}


## Japan Spoke2 VPC
module "tokyo_spoke2_vpc" {
  source = "terraform-aws-modules/vpc/aws"
  providers = {
    aws = aws.tokyo-provider
  }

  name                             = var.tokyo.spoke_vpc2.name
  region                           = var.tokyo.region
  cidr                             = var.tokyo.spoke_vpc2.cidr
  create_igw                       = false
  create_private_nat_gateway_route = false

  enable_dns_hostnames          = true
  enable_dns_support            = true
  manage_default_route_table    = false
  manage_default_security_group = false

  azs                = data.aws_availability_zones.tokyo_azs.names
  intra_subnets      = var.tokyo.spoke_vpc2.private_subnets_cidr
  intra_subnet_names = var.tokyo.spoke_vpc2.private_subnets_names
  intra_subnet_tags  = var.tokyo.tags

  tags = var.tokyo.tags
}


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
