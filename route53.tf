#############################################################
# spoke 0 records
#############################################################
# ssm
resource "aws_route53_zone" "spoke0_ssm_zone" {
  name = "ssm.${var.aws_region}.amazonaws.com"

  #   vpc {
  #     vpc_id = aws_vpc.hub_vpc.id
  #   }

  # Add multiple `vpc` blocks to associate additional VPCs
  vpc {
    vpc_id = aws_vpc.spoke_vpc_0.id
  }
}

resource "aws_route53_record" "spoke0_ssm_record" {
  zone_id = aws_route53_zone.spoke0_ssm_zone.id
  name    = "ssm.${var.aws_region}.amazonaws.com"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.ssm.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.ssm.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

# ssmmessages
resource "aws_route53_zone" "spoke0_ssmmessages_zone" {
  name = "ssmmessages.${var.aws_region}.amazonaws.com"

  #   vpc {
  #     vpc_id = aws_vpc.hub_vpc.id
  #   }

  # Add multiple `vpc` blocks to associate additional VPCs
  vpc {
    vpc_id = aws_vpc.spoke_vpc_0.id
  }
}

resource "aws_route53_record" "spoke0_ssmmessages_record" {
  zone_id = aws_route53_zone.spoke0_ssmmessages_zone.id
  name    = "ssmmessages.${var.aws_region}.amazonaws.com"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.ssm_messages.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.ssm_messages.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

# ec2messages
resource "aws_route53_zone" "spoke0_ec2messages_zone" {
  name = "ec2messages.${var.aws_region}.amazonaws.com"

  #   vpc {
  #     vpc_id = aws_vpc.hub_vpc.id
  #   }

  # Add multiple `vpc` blocks to associate additional VPCs
  vpc {
    vpc_id = aws_vpc.spoke_vpc_0.id
  }
}

resource "aws_route53_record" "spoke0_ec2messages_record" {
  zone_id = aws_route53_zone.spoke0_ec2messages_zone.id
  name    = "ec2messages.${var.aws_region}.amazonaws.com"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.ec2_messages.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.ec2_messages.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}


# s3
resource "aws_route53_zone" "spoke0_s3_zone" {
  name = "s3.${var.aws_region}.amazonaws.com"

  #   vpc {
  #     vpc_id = aws_vpc.hub_vpc.id
  #   }

  # Add multiple `vpc` blocks to associate additional VPCs
  vpc {
    vpc_id = aws_vpc.spoke_vpc_0.id
  }
}

resource "aws_route53_record" "spoke0_s3_record" {
  zone_id = aws_route53_zone.spoke0_s3_zone.id
  name    = "s3.${var.aws_region}.amazonaws.com"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.s3_interface_endpoint.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.s3_interface_endpoint.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_record" "spoke0_all_s3_record" {
  zone_id = aws_route53_zone.spoke0_s3_zone.id
  name    = "*.s3.${var.aws_region}.amazonaws.com"
  type    = "A"

  alias {
    name                   = aws_vpc_endpoint.s3_interface_endpoint.dns_entry[0].dns_name
    zone_id                = aws_vpc_endpoint.s3_interface_endpoint.dns_entry[0].hosted_zone_id
    evaluate_target_health = false
  }
}
