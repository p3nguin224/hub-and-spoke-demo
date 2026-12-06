#############################################################
# S3 Bucket Creation for Frontend File Transfer
#############################################################
resource "aws_s3_bucket" "demo_bucket" {
  bucket_prefix = "${var.s3_bucket_name}-bucket-"
  force_destroy = true

  tags = {
    terraform = "true"
  }
}
