#############################################################
# S3 Bucket Creation for Frontend File Transfer
#############################################################
resource "aws_s3_bucket" "demo_bucket" {
  bucket_prefix = "${var.s3_bucket_prefix}-bucket-"
  force_destroy = true

  tags = {
    terraform = "true"
  }
}


# bucket policy to allow access to Ireland Role
resource "aws_s3_bucket_policy" "demo_bucket_cross_account" {
  bucket = aws_s3_bucket.demo_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowIrelandRoleListBucket"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.ireland.account_id}:role/share-endpoints-ssm-s3-role"
        }
        Action   = "s3:ListBucket"
        Resource = aws_s3_bucket.demo_bucket.arn
      },
      {
        Sid    = "AllowIrelandRoleObjectAccess"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.ireland.account_id}:role/share-endpoints-ssm-s3-role"
        }
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = "${aws_s3_bucket.demo_bucket.arn}/*"
      }
    ]
  })
}
