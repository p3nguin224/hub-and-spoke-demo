locals {
  ## sgp_spoke_cidrs will be used to allow inbound 443 at Singapore HUB endpoints security groups
  ## secrutiy groups are in Singapore
  sgp_spoke_cidrs = {
    sgp_spoke_1_cidr = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_cidr
    spg_spoke_2_cidr = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_cidr
  }

  added_inbound_cidr_for_sgp_hub_endpoints = {
    tky_spoke1_cidr = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_cidr
    irl_spoke2_cidr = data.terraform_remote_state.vpc.outputs.ireland_spoke2_vpc_cidr
  }

  ## list of security group which will open outbound 443 to Singapore HUB endpoints security groups
  ## secrutiy groups are in Singapore
  sgp_spoke_instance_security_group_ids = {
    spoke1_instance_security_group_id = aws_security_group.sgp_spoke1_instance_sg.id
    spoke2_instance_security_group_id = aws_security_group.sgp_spoke2_instance_sg.id
  }

  ## tky_spoke_cidrs will be used to allow inbound 443 from endpoints sg
  ## secrutiy groups are in Tokyo
  tky_spoke_cidrs = {
    tky_spoke_1_cidr = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_cidr
    spg_spoke_2_cidr = data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_cidr
  }

  ## list of security group which will open outbound 443 to tky_hub
  ## secrutiy groups are in Tokyo
  tky_spoke_instance_security_group_ids = {
    spoke1_instance_security_group_id = aws_security_group.tky_spoke1_instance_sg.id
    spoke2_instance_security_group_id = aws_security_group.tky_spoke2_instance_sg.id
  }


  ## irl_spoke_cidrs will be used to allow inbound 443 from endpoints sg
  ## secrutiy groups are in ireland
  irl_spoke_cidrs = {
    irl_spoke_1_cidr = data.terraform_remote_state.vpc.outputs.ireland_spoke1_vpc_cidr
    spg_spoke_2_cidr = data.terraform_remote_state.vpc.outputs.ireland_spoke2_vpc_cidr
  }

  ## list of security group which will open outbound 443 to irl_hub
  ## secrutiy groups are in ireland
  irl_spoke_instance_security_group_ids = {
    spoke1_instance_security_group_id = aws_security_group.irl_spoke1_instance_sg.id
    spoke2_instance_security_group_id = aws_security_group.irl_spoke2_instance_sg.id
  }
}

#############################################################
# Singapore 
#############################################################

## Singapore Security Groups
resource "aws_security_group" "sgp_hub_endpoints_sg" {
  name        = "${var.singapore.hub_prefix}-endpoints-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_id

  tags = {
    Name = "${var.singapore.hub_prefix}-endpoints-sg"
  }
}

resource "aws_security_group" "sgp_spoke1_instance_sg" {
  name        = "${var.singapore.spoke_prefix}1-instance-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_id

  tags = {
    Name = "${var.singapore.spoke_prefix}1-instance-sg"
  }
}

resource "aws_security_group" "sgp_spoke2_instance_sg" {
  name        = "${var.singapore.spoke_prefix}2-instance-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_id

  tags = {
    Name = "${var.singapore.spoke_prefix}2-instance-sg"
  }
}


### hub enpoint sg inbound rules
resource "aws_vpc_security_group_ingress_rule" "sgp_hub_endpoints_inbound_rules" {
  for_each          = merge(local.sgp_spoke_cidrs, local.added_inbound_cidr_for_sgp_hub_endpoints)
  security_group_id = aws_security_group.sgp_hub_endpoints_sg.id

  cidr_ipv4   = each.value
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}


### spoke instances sg outbound rules
resource "aws_vpc_security_group_egress_rule" "sgp_spoke_instnace_outbound_rules" {
  for_each          = local.sgp_spoke_instance_security_group_ids
  security_group_id = each.value

  cidr_ipv4   = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_cidr
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}




#############################################################
# Tokyo 
#############################################################

## tokyo Security Groups
resource "aws_security_group" "tky_hub_endpoints_sg" {
  provider    = aws.tokyo-provider
  name        = "${var.tokyo.hub_prefix}-endpoints-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_id

  tags = {
    Name = "${var.tokyo.hub_prefix}-endpoints-sg"
  }
}

resource "aws_security_group" "tky_spoke1_instance_sg" {
  provider    = aws.tokyo-provider
  name        = "${var.tokyo.spoke_prefix}1-instance-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id

  tags = {
    Name = "${var.tokyo.spoke_prefix}1-instance-sg"
  }
}

resource "aws_security_group" "tky_spoke2_instance_sg" {
  provider    = aws.tokyo-provider
  name        = "${var.tokyo.spoke_prefix}2-instance-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_id

  tags = {
    Name = "${var.tokyo.spoke_prefix}2-instance-sg"
  }
}


### tokyo hub enpoints inbound rules
resource "aws_vpc_security_group_ingress_rule" "tky_hub_endpoints_inbound_rules" {
  provider          = aws.tokyo-provider
  for_each          = local.tky_spoke_cidrs
  security_group_id = aws_security_group.tky_hub_endpoints_sg.id

  cidr_ipv4   = each.value
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}


### tokyo spoke instances outbound rules
resource "aws_vpc_security_group_egress_rule" "tky_spoke_instnace_outbound_rules" {
  provider          = aws.tokyo-provider
  for_each          = local.tky_spoke_instance_security_group_ids
  security_group_id = each.value

  cidr_ipv4   = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_cidr
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}


#### Tokyo Spoke to Singapore Hub outbound rule
resource "aws_vpc_security_group_egress_rule" "tky_spoke1_instance_sgp_hub_outbound_rule" {
  provider          = aws.tokyo-provider
  security_group_id = aws_security_group.tky_spoke1_instance_sg.id

  cidr_ipv4   = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_cidr
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}



#############################################################
# ireland 
#############################################################

## ireland Security Groups
resource "aws_security_group" "irl_hub_endpoints_sg" {
  provider    = aws.ireland-provider
  name        = "${var.ireland.hub_prefix}-endpoints-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.ireland_hub_vpc_id

  tags = {
    Name = "${var.ireland.hub_prefix}-endpoints-sg"
  }
}

resource "aws_security_group" "irl_spoke1_instance_sg" {
  provider    = aws.ireland-provider
  name        = "${var.ireland.spoke_prefix}1-instance-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.ireland_spoke1_vpc_id

  tags = {
    Name = "${var.ireland.spoke_prefix}1-instance-sg"
  }
}

resource "aws_security_group" "irl_spoke2_instance_sg" {
  provider    = aws.ireland-provider
  name        = "${var.ireland.spoke_prefix}2-instance-sg"
  description = "Allow HTTPS from the hub and all peered spoke VPCs to the centralized interface endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.ireland_spoke2_vpc_id

  tags = {
    Name = "${var.ireland.spoke_prefix}2-instance-sg"
  }
}


### ireland hub enpoints inbound rules
resource "aws_vpc_security_group_ingress_rule" "irl_hub_endpoints_inbound_rules" {
  provider          = aws.ireland-provider
  for_each          = local.irl_spoke_cidrs
  security_group_id = aws_security_group.irl_hub_endpoints_sg.id

  cidr_ipv4   = each.value
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}


### ireland spoke instances outbound rules
resource "aws_vpc_security_group_egress_rule" "irl_spoke_instnace_outbound_rules" {
  provider          = aws.ireland-provider
  for_each          = local.irl_spoke_instance_security_group_ids
  security_group_id = each.value

  cidr_ipv4   = data.terraform_remote_state.vpc.outputs.ireland_hub_vpc_cidr
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}

#### ireland Spoke to Singapore Hub outbound rule
resource "aws_vpc_security_group_egress_rule" "irl_spoke2_instance_sgp_hub_outbound_rule" {
  provider          = aws.ireland-provider
  security_group_id = aws_security_group.irl_spoke2_instance_sg.id

  cidr_ipv4   = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_cidr
  from_port   = 443
  ip_protocol = "tcp"
  to_port     = 443
}
