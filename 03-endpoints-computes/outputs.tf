output "instance_ids" {
  description = "Instance IDs for Session Manager access"
  value = {
    sgp_spoke1_instance01 = "aws ssm start-session --target ${aws_instance.sgp_spoke-private-instances["spoke1"].id} --region ${var.singapore.region}"
    sgp_spoke2_instance02 = "aws ssm start-session --target ${aws_instance.sgp_spoke-private-instances["spoke2"].id} --region ${var.singapore.region}"

    tky_spoke1_instance01 = "aws ssm start-session --target ${aws_instance.tky_spoke-private-instances["spoke1"].id} --region ${var.tokyo.region}"
    tky_spoke2_instance02 = "aws ssm start-session --target ${aws_instance.tky_spoke-private-instances["spoke2"].id} --region ${var.tokyo.region}"

    irl_spoke1_instance01 = "aws ssm start-session --target ${aws_instance.irl_spoke-private-instances["spoke1"].id} --region ${var.ireland.region}"
    irl_spoke2_instance02 = "aws ssm start-session --target ${aws_instance.irl_spoke-private-instances["spoke2"].id} --region ${var.ireland.region}"
  }
}


output "s3_bucket" {
  description = "S3 Buckets for file transfer"
  value = {
    bucket_name = aws_s3_bucket.demo_bucket.bucket
    bucket_arn  = aws_s3_bucket.demo_bucket.arn
  }
}


output "route53_records" {
  description = "Route53 endpoint record FQDNs for Singapore and Tokyo"
  value = {
    singapore_records = [for r in aws_route53_record.sgp_phz_endpoint_records : r.fqdn]
    tokyo_records     = [for r in aws_route53_record.tky_phz_endpoint_records : r.fqdn]
    ireland_records   = [for r in aws_route53_record.irl_phz_endpoint_records : r.fqdn]
  }
}
