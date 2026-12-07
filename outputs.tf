#############################################################
# Outputs for Session Manager Resources
#############################################################

output "instance_ids" {
  description = "Instance IDs for Session Manager access"
  value = {
    instance01 = aws_instance.spoke0-private-instance.id
    # instance02 = aws_instance.spoke1-private-instance.id
    # instance03 = aws_instance.frontend_private_instance03.id
  }
}

output "session_manager_role_arn" {
  description = "ARN of the Session Manager IAM role"
  value       = aws_iam_role.share_endpoint_ssm_s3_role.arn
}

output "vpc_endpoints" {
  description = "VPC Endpoints for Session Manager"
  value = {
    ssm          = aws_vpc_endpoint.ssm.id
    ssm_messages = aws_vpc_endpoint.ssm_messages.id
    ec2_messages = aws_vpc_endpoint.ec2_messages.id
    s3           = aws_vpc_endpoint.s3_interface_endpoint.id
  }
}

output "session_manager_commands" {
  description = "AWS CLI commands to connect to instances via Session Manager"
  # Install SessionManager Plugin
  # https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html
  value = {
    instance01 = "aws ssm start-session --target ${aws_instance.spoke0-private-instance.id} --region ${var.aws_region}"
    # instance02 = "aws ssm start-session --target ${aws_instance.spoke1-private-instance.id} --region ${var.aws_region_1}"
    # instance03 = "aws ssm start-session --target ${aws_instance.frontend_private_instance03.id}"
  }
}

output "s3_bucket" {
  description = "S3 Buckets for file transfer"
  value = {
    bucket_name = aws_s3_bucket.demo_bucket.bucket
    bucket_arn  = aws_s3_bucket.demo_bucket.arn
  }
}
