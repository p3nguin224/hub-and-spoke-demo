#############################################################
# Network Resources
#############################################################
resource "aws_vpc" "spoke_vpc_1" {
  provider             = aws.tokyo-region
  cidr_block           = var.spoke1_vpc_address_space
  enable_dns_hostnames = true

  tags = {
    Name      = "spoke-vpc-1"
    terraform = true
  }
}

resource "aws_subnet" "spoke1_private_subnet" {
  provider          = aws.tokyo-region
  vpc_id            = aws_vpc.spoke_vpc_1.id
  cidr_block        = var.spoke1_private_subnet_space
  availability_zone = data.aws_availability_zones.tokyo_azs.names[0]

  tags = {
    Name = "spoke1-private-subnet-${var.aws_region}"
  }
}

resource "aws_route_table" "spoke1_private_rtb" {
  provider = aws.tokyo-region
  vpc_id   = aws_vpc.spoke_vpc_1.id

  tags = {
    Name = "spoke1-private-rtb"
  }
}

resource "aws_route_table_association" "spoke1_private_subnet_association" {
  provider       = aws.tokyo-region
  subnet_id      = aws_subnet.spoke1_private_subnet.id
  route_table_id = aws_route_table.spoke1_private_rtb.id
}

#############################################################
# Security Resources
#############################################################
resource "aws_security_group" "spoke1_instances_sg" {
  provider    = aws.tokyo-region
  name        = "spoke1-private-instance-sg"
  description = "Security group for private EC2 instances"
  vpc_id      = aws_vpc.spoke_vpc_1.id

  tags = {
    Name = "spoke1-private-instance-sg"
  }
}

# Ingress rule for HTTPS traffic from VPC
resource "aws_vpc_security_group_egress_rule" "spoke1_instances_https_egress" {
  provider          = aws.tokyo-region
  security_group_id = aws_security_group.spoke1_instances_sg.id
  cidr_ipv4         = var.hub_vpc_address_space
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  description       = "HTTPS to HUB VPC for SSM & S3 Endpoint Access"

  tags = {
    Name = "spoke1-private-instance-egress"
  }
}
