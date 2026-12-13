locals {

  sgp_zones = {
    ssm         = "ssm.${var.singapore.region}.amazonaws.com"
    ssmmessages = "ssmmessages.${var.singapore.region}.amazonaws.com"
    ec2messages = "ec2messages.${var.singapore.region}.amazonaws.com"
    s3          = "s3.${var.singapore.region}.amazonaws.com"
  }


  tky_zones = {
    ssm         = "ssm.${var.tokyo.region}.amazonaws.com"
    ssmmessages = "ssmmessages.${var.tokyo.region}.amazonaws.com"
    ec2messages = "ec2messages.${var.tokyo.region}.amazonaws.com"
    #s3          = "s3.${var.tokyo.region}.amazonaws.com"
  }

  irl_zones = {
    ssm         = "ssm.${var.ireland.region}.amazonaws.com"
    ssmmessages = "ssmmessages.${var.ireland.region}.amazonaws.com"
    ec2messages = "ec2messages.${var.ireland.region}.amazonaws.com"
    #s3          = "s3.${var.ireland.region}.amazonaws.com"
  }

}

#############################################################
# Singapore 
#############################################################
## Singapore Route 53 Private Host Zones
resource "aws_route53_zone" "sgp_phz_zones" {
  for_each = local.sgp_zones
  name     = each.value

  # spoke1_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_id
  }

  # spoke2_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_id
  }

  lifecycle {
    ignore_changes = [vpc]
  }
}



## Singapore Route 53 records in Each PHZ
resource "aws_route53_record" "sgp_phz_endpoint_records" {
  for_each = local.sgp_zones
  zone_id  = aws_route53_zone.sgp_phz_zones[each.key].id
  name     = each.value
  type     = "A"

  alias {
    name                   = aws_vpc_endpoint.sgp_hub_endpoints[each.key].dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.sgp_hub_endpoints[each.key].dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

## Need extra record for s3 with * to allow bucket queries
resource "aws_route53_record" "sgp_phz_wildcard_s3_record" {
  zone_id = aws_route53_zone.sgp_phz_zones["s3"].id
  name    = "*.s3.${var.singapore.region}.amazonaws.com"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.sgp_hub_endpoints["s3"].dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.sgp_hub_endpoints["s3"].dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}



#############################################################
# Tokyo 
#############################################################
## Tokyo Route 53 Private Host Zones
resource "aws_route53_zone" "tky_phz_zones" {
  provider = aws.tokyo-provider
  for_each = local.tky_zones
  name     = each.value

  # spoke1_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id
  }

  # spoke2_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_id
  }

  lifecycle {
    ignore_changes = [vpc]
  }
}

## Tokyo Route 53 records in Each PHZ
resource "aws_route53_record" "tky_phz_endpoint_records" {
  provider = aws.tokyo-provider
  for_each = local.tky_zones
  zone_id  = aws_route53_zone.tky_phz_zones[each.key].id
  name     = each.value
  type     = "A"

  alias {
    name                   = aws_vpc_endpoint.tky_hub_endpoints[each.key].dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.tky_hub_endpoints[each.key].dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}



#############################################################
# Ireland 
#############################################################
## ireland Route 53 Private Host Zones
resource "aws_route53_zone" "irl_phz_zones" {
  provider = aws.ireland-provider
  for_each = local.irl_zones
  name     = each.value

  # spoke1_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.ireland_spoke1_vpc_id
  }

  # spoke2_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.ireland_spoke2_vpc_id
  }

  lifecycle {
    ignore_changes = [vpc]
  }
}

## ireland Route 53 records in Each PHZ
resource "aws_route53_record" "irl_phz_endpoint_records" {
  provider = aws.ireland-provider
  for_each = local.irl_zones
  zone_id  = aws_route53_zone.irl_phz_zones[each.key].id
  name     = each.value
  type     = "A"

  alias {
    name                   = aws_vpc_endpoint.irl_hub_endpoints[each.key].dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.irl_hub_endpoints[each.key].dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}


#############################################################
# Cross Regions Records 
#############################################################
### To Tokyo Spoke1
resource "aws_route53_zone_association" "vpc_zone_association_s3_to_tky_spoke1" {
  zone_id    = aws_route53_zone.sgp_phz_zones["s3"].zone_id
  vpc_id     = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id
  vpc_region = var.tokyo.region
}


### To Ireland Spoke2
#### "aws_route53_vpc_association_authorization" is requried 
#### to associate VPC from different account
resource "aws_route53_vpc_association_authorization" "vpc_zone_association_s3_to_irl_spoke2_auth" {
  vpc_id     = data.terraform_remote_state.vpc.outputs.ireland_spoke2_vpc_id
  vpc_region = var.ireland.region
  zone_id    = aws_route53_zone.sgp_phz_zones["s3"].zone_id
}

resource "aws_route53_zone_association" "vpc_zone_association_s3_to_irl_spoke2" {
  provider = aws.ireland-provider

  zone_id    = aws_route53_vpc_association_authorization.vpc_zone_association_s3_to_irl_spoke2_auth.zone_id
  vpc_id     = aws_route53_vpc_association_authorization.vpc_zone_association_s3_to_irl_spoke2_auth.vpc_id
  vpc_region = var.ireland.region
}
