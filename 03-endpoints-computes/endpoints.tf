locals {
  # those endpoints will be created in Hub
  sgp_endpoints = {
    ssm         = "com.amazonaws.${var.singapore.region}.ssm"
    ssmmessages = "com.amazonaws.${var.singapore.region}.ssmmessages"
    ec2messages = "com.amazonaws.${var.singapore.region}.ec2messages"
    s3          = "com.amazonaws.${var.singapore.region}.s3"
  }

  tky_endpoints = {
    ssm         = "com.amazonaws.${var.tokyo.region}.ssm"
    ssmmessages = "com.amazonaws.${var.tokyo.region}.ssmmessages"
    ec2messages = "com.amazonaws.${var.tokyo.region}.ec2messages"
    s3          = "com.amazonaws.${var.tokyo.region}.s3"
  }

  irl_endpoints = {
    ssm         = "com.amazonaws.${var.ireland.region}.ssm"
    ssmmessages = "com.amazonaws.${var.ireland.region}.ssmmessages"
    ec2messages = "com.amazonaws.${var.ireland.region}.ec2messages"
    s3          = "com.amazonaws.${var.ireland.region}.s3"
  }


}

#############################################################
# Singapore 
#############################################################
## Singapore Hub endpoints
resource "aws_vpc_endpoint" "sgp_hub_endpoints" {

  for_each          = local.sgp_endpoints
  vpc_id            = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_id
  service_name      = each.value
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.singapore_hub_vpc_private_subnets_id

  security_group_ids  = [aws_security_group.sgp_hub_endpoints_sg.id]
  private_dns_enabled = false

  tags = {
    Name = "sgp-hub-${each.key}-endpoint"
  }
}



#############################################################
# Tokyo
#############################################################
## Tokyo Hub endpoints
resource "aws_vpc_endpoint" "tky_hub_endpoints" {
  provider          = aws.tokyo-provider
  for_each          = local.tky_endpoints
  vpc_id            = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_id
  service_name      = each.value
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.tokyo_hub_vpc_private_subnets_id

  security_group_ids  = [aws_security_group.tky_hub_endpoints_sg.id]
  private_dns_enabled = false

  tags = {
    Name = "tky-hub-${each.key}-endpoint"
  }
}


#############################################################
# ireland
#############################################################
## ireland Hub endpoints
resource "aws_vpc_endpoint" "irl_hub_endpoints" {
  provider          = aws.ireland-provider
  for_each          = local.irl_endpoints
  vpc_id            = data.terraform_remote_state.vpc.outputs.ireland_hub_vpc_id
  service_name      = each.value
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.ireland_hub_vpc_private_subnets_id

  security_group_ids  = [aws_security_group.irl_hub_endpoints_sg.id]
  private_dns_enabled = false

  tags = {
    Name = "irl-hub-${each.key}-endpoint"
  }
}
