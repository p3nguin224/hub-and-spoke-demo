#############################################################
# Singapore Side
#############################################################
## Singapore Hub - Spoke 1 peering
resource "aws_vpc_peering_connection" "sgp_hub_spoke1_vpc_peer" {
  # Requester
  vpc_id = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_id

  # Accepter
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_id

  # Hub and Spoke are same region so OK
  auto_accept = true
  tags = {
    Name = "${var.singapore.region}_hub_spoke1_vpc_peer"
  }
}

## Singapore Hub - Spoke 2 peering
resource "aws_vpc_peering_connection" "sgp_hub_spoke2_vpc_peer" {
  # Requester
  vpc_id = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_id

  # Accepter
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_id

  # Hub and Spoke are same region so OK
  auto_accept = true
  tags = {
    Name = "${var.singapore.region}_hub_spoke2_vpc_peer"
  }
}


# add routes to Hub Route Tables
resource "aws_route" "sgp_hub_to_spoke1_route" {
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_spoke1_vpc_peer.id
}

resource "aws_route" "sgp_hub_to_spoke2_route" {
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_spoke2_vpc_peer.id
}


# add routes to Spoke1 Route Tables
resource "aws_route" "sgp_spoke1_to_hub_route" {
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_spoke1_vpc_peer.id
}

# add routes to Spoke2 Route Tables
resource "aws_route" "sgp_spoke2_to_hub_route" {
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_spoke2_vpc_peer.id
}



#############################################################
# tokyo Side
#############################################################
## tokyo Hub - Spoke 1 peering
resource "aws_vpc_peering_connection" "tky_hub_spoke1_vpc_peer" {
  provider = aws.tokyo-provider
  # Requester
  vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_id

  # Accepter
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id

  # Hub and Spoke are same region so OK
  auto_accept = true
  tags = {
    Name = "${var.tokyo.region}_hub_spoke1_vpc_peer"
  }
}

## tokyo Hub - Spoke 2 peering
resource "aws_vpc_peering_connection" "tky_hub_spoke2_vpc_peer" {
  provider = aws.tokyo-provider
  # Requester
  vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_id

  # Accepter
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_id

  # Hub and Spoke are same region so OK
  auto_accept = true
  tags = {
    Name = "${var.tokyo.region}_hub_spoke2_vpc_peer"
  }
}


# add routes to Hub Route Tables
resource "aws_route" "tky_hub_to_spoke1_route" {
  provider                  = aws.tokyo-provider
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.tky_hub_spoke1_vpc_peer.id
}

resource "aws_route" "tky_hub_to_spoke2_route" {
  provider                  = aws.tokyo-provider
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.tky_hub_spoke2_vpc_peer.id
}


# add routes to Spoke1 Route Tables
resource "aws_route" "tky_spoke1_to_hub_route" {
  provider                  = aws.tokyo-provider
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.tky_hub_spoke1_vpc_peer.id
}

# add routes to Spoke2 Route Tables
resource "aws_route" "tky_spoke2_to_hub_route" {
  provider                  = aws.tokyo-provider
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.tky_hub_spoke2_vpc_peer.id
}



#############################################################
# Cross Region Peering - Singapore Hub => Tokyo Spoke 1 
#############################################################
resource "aws_vpc_peering_connection" "sgp_hub_tky_spoke1_vpc_peer" {
  # Requester
  vpc_id = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_id

  # Accepter
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id
  peer_region = var.tokyo.region

  tags = {
    Name = "${var.singapore.region}_hub_${var.tokyo.region}_spoke1_vpc_peer"
  }
}

resource "aws_vpc_peering_connection_accepter" "hub_spoke1_vpc_peer_Accepter" {
  provider                  = aws.tokyo-provider
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_tky_spoke1_vpc_peer.id
  auto_accept               = true

  tags = {
    Side = "${var.singapore.region}_hub_${var.tokyo.region}_spoke1_vpc_peer"
  }
}


# add route to Tokyo Spoke1 subnets Route Tables
resource "aws_route" "tky_spoke1_to_sgp_hub_route" {
  provider                  = aws.tokyo-provider
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_tky_spoke1_vpc_peer.id
}

# add route to Singpore Hub subnets Route Tables
resource "aws_route" "sgp_hub_to_tky_spoke1_route" {
  for_each                  = toset(data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_private_route_table_ids)
  route_table_id            = each.value
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.sgp_hub_tky_spoke1_vpc_peer.id
}




