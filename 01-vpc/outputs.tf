#############################################################
# Singapore 
#############################################################
## Singapore Hub VPC
output "singapore_hub_vpc_id" {
  value = module.singapore_hub_vpc.vpc_id
}

output "singapore_hub_vpc_cidr" {
  value = module.singapore_hub_vpc.vpc_cidr_block
}

output "singapore_hub_vpc_azs" {
  value = module.singapore_hub_vpc.azs
}

output "singapore_hub_vpc_private_subnets_cidr_blocks" {
  value = module.singapore_hub_vpc.intra_subnets_cidr_blocks
}

output "singapore_hub_vpc_private_subnets_id" {
  value = module.singapore_hub_vpc.intra_subnets
}


output "singapore_hub_vpc_private_route_table_ids" {
  value = module.singapore_hub_vpc.intra_route_table_ids
}


## Singapore Spoke1 VPC 
output "singapore_spoke1_vpc_id" {
  value = module.singapore_spoke1_vpc.vpc_id
}

output "singapore_spoke1_vpc_cidr" {
  value = module.singapore_spoke1_vpc.vpc_cidr_block
}

output "singapore_spoke1_vpc_azs" {
  value = module.singapore_spoke1_vpc.azs
}

output "singapore_spoke1_vpc_private_subnets_cidr_blocks" {
  value = module.singapore_spoke1_vpc.intra_subnets_cidr_blocks
}

output "singapore_spoke1_vpc_private_subnets_id" {
  value = module.singapore_spoke1_vpc.intra_subnets
}

output "singapore_spoke1_vpc_private_route_table_ids" {
  value = module.singapore_spoke1_vpc.intra_route_table_ids
}




## Singapore Spoke2 VPC
output "singapore_spoke2_vpc_id" {
  value = module.singapore_spoke2_vpc.vpc_id
}

output "singapore_spoke2_vpc_cidr" {
  value = module.singapore_spoke2_vpc.vpc_cidr_block
}

output "singapore_spoke2_vpc_azs" {
  value = module.singapore_spoke2_vpc.azs
}

output "singapore_spoke2_vpc_private_subnets_cidr_blocks" {
  value = module.singapore_spoke2_vpc.intra_subnets_cidr_blocks
}

output "singapore_spoke2_vpc_private_subnets_id" {
  value = module.singapore_spoke2_vpc.intra_subnets
}

output "singapore_spoke2_vpc_private_route_table_ids" {
  value = module.singapore_spoke2_vpc.intra_route_table_ids
}


#############################################################
# Tokyo 
#############################################################
## Tokyo Hub VPC
output "tokyo_hub_vpc_id" {
  value = module.tokyo_hub_vpc.vpc_id
}

output "tokyo_hub_vpc_cidr" {
  value = module.tokyo_hub_vpc.vpc_cidr_block
}

output "tokyo_hub_vpc_azs" {
  value = module.tokyo_hub_vpc.azs
}

output "tokyo_hub_vpc_private_subnets_cidr_blocks" {
  value = module.tokyo_hub_vpc.intra_subnets_cidr_blocks
}

output "tokyo_hub_vpc_private_subnets_id" {
  value = module.tokyo_hub_vpc.intra_subnets
}

output "tokyo_hub_vpc_private_route_table_ids" {
  value = module.tokyo_hub_vpc.intra_route_table_ids
}


## Tokyo Spoke1 VPC 
output "tokyo_spoke1_vpc_id" {
  value = module.tokyo_spoke1_vpc.vpc_id
}

output "tokyo_spoke1_vpc_cidr" {
  value = module.tokyo_spoke1_vpc.vpc_cidr_block
}

output "tokyo_spoke1_vpc_azs" {
  value = module.tokyo_spoke1_vpc.azs
}

output "tokyo_spoke1_vpc_private_subnets_cidr_blocks" {
  value = module.tokyo_spoke1_vpc.intra_subnets_cidr_blocks
}

output "tokyo_spoke1_vpc_private_subnets_id" {
  value = module.tokyo_spoke1_vpc.intra_subnets
}

output "tokyo_spoke1_vpc_private_route_table_ids" {
  value = module.tokyo_spoke1_vpc.intra_route_table_ids
}

## Tokyo Spoke2 VPC
output "tokyo_spoke2_vpc_id" {
  value = module.tokyo_spoke2_vpc.vpc_id
}

output "tokyo_spoke2_vpc_cidr" {
  value = module.tokyo_spoke2_vpc.vpc_cidr_block
}

output "tokyo_spoke2_vpc_azs" {
  value = module.tokyo_spoke2_vpc.azs
}

output "tokyo_spoke2_vpc_private_subnets_cidr_blocks" {
  value = module.tokyo_spoke2_vpc.intra_subnets_cidr_blocks
}

output "tokyo_spoke2_vpc_private_subnets_id" {
  value = module.tokyo_spoke2_vpc.intra_subnets
}

output "tokyo_spoke2_vpc_private_route_table_ids" {
  value = module.tokyo_spoke2_vpc.intra_route_table_ids
}


#############################################################
# ireland 
#############################################################
## ireland Hub VPC
output "ireland_hub_vpc_id" {
  value = module.ireland_hub_vpc.vpc_id
}

output "ireland_hub_vpc_cidr" {
  value = module.ireland_hub_vpc.vpc_cidr_block
}

output "ireland_hub_vpc_azs" {
  value = module.ireland_hub_vpc.azs
}

output "ireland_hub_vpc_private_subnets_cidr_blocks" {
  value = module.ireland_hub_vpc.intra_subnets_cidr_blocks
}

output "ireland_hub_vpc_private_subnets_id" {
  value = module.ireland_hub_vpc.intra_subnets
}

output "ireland_hub_vpc_private_route_table_ids" {
  value = module.ireland_hub_vpc.intra_route_table_ids
}


## ireland Spoke1 VPC 
output "ireland_spoke1_vpc_id" {
  value = module.ireland_spoke1_vpc.vpc_id
}

output "ireland_spoke1_vpc_cidr" {
  value = module.ireland_spoke1_vpc.vpc_cidr_block
}

output "ireland_spoke1_vpc_azs" {
  value = module.ireland_spoke1_vpc.azs
}

output "ireland_spoke1_vpc_private_subnets_cidr_blocks" {
  value = module.ireland_spoke1_vpc.intra_subnets_cidr_blocks
}

output "ireland_spoke1_vpc_private_subnets_id" {
  value = module.ireland_spoke1_vpc.intra_subnets
}

output "ireland_spoke1_vpc_private_route_table_ids" {
  value = module.ireland_spoke1_vpc.intra_route_table_ids
}

## ireland Spoke2 VPC
output "ireland_spoke2_vpc_id" {
  value = module.ireland_spoke2_vpc.vpc_id
}

output "ireland_spoke2_vpc_cidr" {
  value = module.ireland_spoke2_vpc.vpc_cidr_block
}

output "ireland_spoke2_vpc_azs" {
  value = module.ireland_spoke2_vpc.azs
}

output "ireland_spoke2_vpc_private_subnets_cidr_blocks" {
  value = module.ireland_spoke2_vpc.intra_subnets_cidr_blocks
}

output "ireland_spoke2_vpc_private_subnets_id" {
  value = module.ireland_spoke2_vpc.intra_subnets
}

output "ireland_spoke2_vpc_private_route_table_ids" {
  value = module.ireland_spoke2_vpc.intra_route_table_ids
}
