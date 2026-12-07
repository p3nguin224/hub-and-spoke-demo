#############################################################
# Network Resources
#############################################################

resource "aws_vpc" "hub_vpc" {

  cidr_block           = var.hub_vpc_address_space
  enable_dns_hostnames = true

  tags = {
    Name      = "hub-vpc"
    terraform = true
  }
}

resource "aws_subnet" "hub-private-subnet" {
  vpc_id            = aws_vpc.hub_vpc.id
  cidr_block        = var.hub_private_subnet_space
  availability_zone = data.aws_availability_zones.singpore_azs.names[0]

  tags = {
    Name = "hub-private-subnet-${var.aws_region}"
  }
}


resource "aws_route_table" "hub_private_rtb" {
  vpc_id = aws_vpc.hub_vpc.id

  tags = {
    Name = "hub-vpc-private-rtb"
  }
}

resource "aws_route_table_association" "hub_private_subnet_association" {
  subnet_id      = aws_subnet.hub-private-subnet.id
  route_table_id = aws_route_table.hub_private_rtb.id
}

#############################################################
# Security Resources
#############################################################
# Security group for VPC Endpoints
resource "aws_security_group" "hub_endpoint_sg" {
  name        = "hub-vpc-endpoint-sg"
  description = "Security group for VPC endpoints"
  vpc_id      = aws_vpc.hub_vpc.id

  tags = {
    Name = "hub-vpc-endpoint-sg"
  }
}

# Ingress rule for HTTPS traffic from Spoke 0 vpc
resource "aws_vpc_security_group_ingress_rule" "vpc_endpoint_https_ingress" {
  security_group_id = aws_security_group.hub_endpoint_sg.id
  cidr_ipv4         = var.spoke0_vpc_address_space
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  description       = "HTTPS from VPC for SSM & S3 Endpoint Access"

  tags = {
    Name = "hub-vpc-endpoint-https-ingress"
  }
}

# Ingress rule for HTTPS traffic from Spoke 1 vpc
resource "aws_vpc_security_group_ingress_rule" "vpc_endpoint_https_ingress1" {
  security_group_id = aws_security_group.hub_endpoint_sg.id
  cidr_ipv4         = var.spoke1_vpc_address_space
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
  description       = "HTTPS from VPC for SSM & S3 Endpoint Access"

  tags = {
    Name = "hub-vpc-endpoint-https-ingress"
  }
}

# # Egress rule for all outbound traffic (VPC endpoints need this for AWS service communication)
# resource "aws_vpc_security_group_egress_rule" "vpc_endpoint_all_egress" {
#   security_group_id = aws_security_group.vpc_endpoint_sg.id
#   cidr_ipv4         = "0.0.0.0/0"
#   ip_protocol       = "-1"
#   description       = "All outbound traffic for VPC endpoint functionality"

#   tags = {
#     Name        = "${var.frontend_prefix}-vpc-endpoint-all-egress"
#     environment = var.frontend_environment
#   }
# }

# IAM ROLES
resource "aws_iam_role" "share_endpoint_ssm_s3_role" {
  name = "share-endpoints-ssm-s3-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "share-endpoints-ssm-s3-role"
  }
}

# Attach AWS managed policy for Session Manager
resource "aws_iam_role_policy_attachment" "session_manager_policy_attachment" {
  role       = aws_iam_role.share_endpoint_ssm_s3_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Customer managed policy for S3 access
resource "aws_iam_policy" "s3_read_policy" {
  name        = "app-s3-read-logs"
  path        = "/"
  description = "Allows reading application log objects from the logs bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        "Effect" : "Allow",
        "Action" : "s3:ListBucket",
        "Resource" : "${aws_s3_bucket.demo_bucket.arn}"
      },
      {
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Effect   = "Allow"
        Resource = "${aws_s3_bucket.demo_bucket.arn}/*"
      }
    ]
  })
}

# Attach S3 access policy 
resource "aws_iam_role_policy_attachment" "s3_policy_attachment" {
  role       = aws_iam_role.share_endpoint_ssm_s3_role.name
  policy_arn = aws_iam_policy.s3_read_policy.arn
}


# Instance profile for EC2 instances
resource "aws_iam_instance_profile" "ssm_s3_profile" {
  name = "ssm_s3_profile"
  role = aws_iam_role.share_endpoint_ssm_s3_role.name

  tags = {
    Name = "ssm_s3_profile"
  }
}



#############################################################
# Interface Endpoints 
#############################################################
resource "aws_vpc_endpoint" "ssm" {
  vpc_id            = aws_vpc.hub_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.ssm"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.hub-private-subnet.id
  ]

  security_group_ids  = [aws_security_group.hub_endpoint_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "hub-ssm-endpoint"
  }
}

resource "aws_vpc_endpoint" "ssm_messages" {
  vpc_id            = aws_vpc.hub_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.ssmmessages"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.hub-private-subnet.id
  ]

  security_group_ids  = [aws_security_group.hub_endpoint_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "hub-ssmmessages-endpoint"
  }
}

resource "aws_vpc_endpoint" "ec2_messages" {
  vpc_id            = aws_vpc.hub_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.ec2messages"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.hub-private-subnet.id
  ]

  security_group_ids  = [aws_security_group.hub_endpoint_sg.id]
  private_dns_enabled = true

  tags = {
    Name = "hub-ec2messages-endpoint"
  }
}

resource "aws_vpc_endpoint" "s3_interface_endpoint" {
  vpc_id            = aws_vpc.hub_vpc.id
  service_name      = "com.amazonaws.${var.aws_region}.s3"
  vpc_endpoint_type = "Interface"
  subnet_ids = [
    aws_subnet.hub-private-subnet.id
  ]

  security_group_ids  = [aws_security_group.hub_endpoint_sg.id]
  private_dns_enabled = true

  dns_options {
    private_dns_only_for_inbound_resolver_endpoint = false
  }

  tags = {
    Name = "hub-s3-endpoint"
  }
}
