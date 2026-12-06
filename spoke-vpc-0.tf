#############################################################
# Network Resources
#############################################################
resource "aws_vpc" "spoke_vpc_0" {
  cidr_block           = var.spoke0_vpc_address_space
  enable_dns_hostnames = true

  tags = {
    Name      = "spoke-vpc-0"
    terraform = true
  }
}

resource "aws_subnet" "spoke0_private_subnet" {
  vpc_id            = aws_vpc.spoke_vpc_0.id
  cidr_block        = var.spoke0_private_subnet_space
  availability_zone = data.aws_availability_zones.singpore_azs.names[0]

  tags = {
    Name = "spoke0-private-subnet-${var.aws_region}"
  }
}

resource "aws_route_table" "spoke0_private_rtb" {
  vpc_id = aws_vpc.spoke_vpc_0.id

  tags = {
    Name = "spoke0-private-rtb"
  }
}

resource "aws_route_table_association" "spoke0_private_subnet_association" {
  subnet_id      = aws_subnet.spoke0_private_subnet.id
  route_table_id = aws_route_table.spoke0_private_rtb.id
}

#############################################################
# Security Resources
#############################################################
resource "aws_security_group" "spoke0_instances_sg" {
  name        = "spoke0-private-instance-sg"
  description = "Security group for private EC2 instances"
  vpc_id      = aws_vpc.spoke_vpc_0.id

  tags = {
    Name = "spoke0-private-instance-sg"
  }
}

# Ingress rule for HTTPS traffic from VPC
resource "aws_vpc_security_group_egress_rule" "spoke0_instances_https_egress" {
  security_group_id = aws_security_group.spoke0_instances_sg.id
  cidr_ipv4         = var.hub_vpc_address_space
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  description       = "HTTPS to HUB VPC for SSM & S3 Endpoint Access"

  tags = {
    Name = "spoke0-private-instance-egress"
  }
}
