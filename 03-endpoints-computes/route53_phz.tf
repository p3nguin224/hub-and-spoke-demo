locals {
  # those endpoints will be created in Singapore Hub
  sgp_zones = {
    ssm         = "ssm.${var.singapore.region}.amazonaws.com"
    ssmmessages = "ssmmessages.${var.singapore.region}.amazonaws.com"
    ec2messages = "ec2messages.${var.singapore.region}.amazonaws.com"
    s3          = "s3.${var.singapore.region}.amazonaws.com"
  }

  # those endpoints will be created in Tokyo Hub
  tky_zones = {
    ssm         = "ssm.${var.tokyo.region}.amazonaws.com"
    ssmmessages = "ssmmessages.${var.tokyo.region}.amazonaws.com"
    ec2messages = "ec2messages.${var.tokyo.region}.amazonaws.com"
    #s3          = "s3.${var.tokyo.region}.amazonaws.com"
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
}

### Extra VCP associatioon in S3 PHZ for cross-region
resource "aws_route53_zone_association" "s3_extra_vpc" {
  zone_id    = aws_route53_zone.sgp_phz_zones["s3"].zone_id
  vpc_id     = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id
  vpc_region = var.tokyo.region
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
