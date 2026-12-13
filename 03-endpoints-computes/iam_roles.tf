#############################################################
# Account 1 ( Singapore - Tokyo )
#############################################################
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
# Account 2 ( Ireland )
#############################################################
# IAM ROLES
resource "aws_iam_role" "irl_share_endpoint_ssm_s3_role" {
  provider = aws.ireland-provider
  name     = "share-endpoints-ssm-s3-role"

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
resource "aws_iam_role_policy_attachment" "irl_session_manager_policy_attachment" {
  provider   = aws.ireland-provider
  role       = aws_iam_role.irl_share_endpoint_ssm_s3_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Customer managed policy for S3 access
resource "aws_iam_policy" "irl_s3_read_policy" {
  provider    = aws.ireland-provider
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
resource "aws_iam_role_policy_attachment" "irl_s3_policy_attachment" {
  provider   = aws.ireland-provider
  role       = aws_iam_role.irl_share_endpoint_ssm_s3_role.name
  policy_arn = aws_iam_policy.irl_s3_read_policy.arn
}


# Instance profile for EC2 instances
resource "aws_iam_instance_profile" "irl_ssm_s3_profile" {
  provider = aws.ireland-provider
  name     = "ssm_s3_profile"
  role     = aws_iam_role.irl_share_endpoint_ssm_s3_role.name

  tags = {
    Name = "ssm_s3_profile"
  }
}
