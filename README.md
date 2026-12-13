# Hub & Spoke VPC Endpoint Sharing POC

Proof of concept for testing AWS Systems Manager (SSM) connections across Hub-and-Spoke VPCs, both within the same region and across different regions.

## Architecture

| Role | Region | CIDR Block |
| :--- | :--- | :--- |
| Hub VPC | Singapore (`ap-southeast-1`) | `10.0.0.0/16` |
| Spoke VPC 0 | Singapore (`ap-southeast-1`) | `10.10.0.0/16` |
| Spoke VPC 1 | Tokyo (`ap-northeast-1`) | `172.16.0.0/16` |

### Architecture Diagram
- [View interactive diagram and notes on Excalidraw](https://link.excalidraw.com/l/1TvXUYpGodL/5VRmPGpfPpR)



### Terraform Outputs

```hcl
Outputs:

instance_ids = {
  "irl_spoke1_instance01" = "aws ssm start-session --target i-0dfa0db08f516c091 --region eu-west-1"
  "irl_spoke2_instance02" = "aws ssm start-session --target i-0bd3ff2bcdd6d816b --region eu-west-1"
  "sgp_spoke1_instance01" = "aws ssm start-session --target i-0d36413eed8859419 --region ap-southeast-1"
  "sgp_spoke2_instance02" = "aws ssm start-session --target i-0e62a7ed05939e784 --region ap-southeast-1"
  "tky_spoke1_instance01" = "aws ssm start-session --target i-02a404d2b0f1d672a --region ap-northeast-1"
  "tky_spoke2_instance02" = "aws ssm start-session --target i-01677e1a750a295c0 --region ap-northeast-1"
}
route53_records = {
  "ireland_records" = [
    "ec2messages.eu-west-1.amazonaws.com",
    "ssm.eu-west-1.amazonaws.com",
    "ssmmessages.eu-west-1.amazonaws.com",
  ]
  "singapore_records" = [
    "ec2messages.ap-southeast-1.amazonaws.com",
    "s3.ap-southeast-1.amazonaws.com",
    "ssm.ap-southeast-1.amazonaws.com",
    "ssmmessages.ap-southeast-1.amazonaws.com",
  ]
  "tokyo_records" = [
    "ec2messages.ap-northeast-1.amazonaws.com",
    "ssm.ap-northeast-1.amazonaws.com",
    "ssmmessages.ap-northeast-1.amazonaws.com",
  ]
}
s3_bucket = {
  "bucket_arn" = "arn:aws:s3:::demo-bucket-698b952e4aa9a4d50bc2bbbff6"
  "bucket_name" = "demo-bucket-698b952e4aa9a4d50bc2bbbff6"
}
```

---

## Connecting to Private EC2 Instances

### Private Instance 01

```bash
$ aws ssm start-session --target i-0dc8645c2ba4013ac --region ap-southeast-1

Starting session with SessionId: sai@hellocloud.io-7u95alc4od36lkd9hi7rk4xku4
$ ip addr
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: enX0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 9001 qdisc fq_codel state UP group default qlen 1000
    link/ether 02:80:94:4d:b5:01 brd ff:ff:ff:ff:ff:ff
    inet 10.0.253.25/24 metric 100 brd 10.0.253.255 scope global dynamic enX0
       valid_lft 2616sec preferred_lft 2616sec
    inet6 fe80::80:94ff:fe4d:b501/64 scope link 
       valid_lft forever preferred_lft forever
$ hostname
ip-10-0-253-25
```


### Accessing the S3 Bucket from an Instance

```bash
$ aws s3 ls s3://hub-spoke-demo-bucket-37440698322dc332e779c10551
```

---

## Findings

1. **Cross-VPC TLS verification failure:** Even when VPC peering is established, the EC2 SSM agent cannot reach an SSM endpoint in a different VPC directly due to TLS certificate verification.
2. **Custom PHZ with `private_dns_enabled`:** Creating a Private Hosted Zone (PHZ) with `private_dns_enabled = true` allows the EC2 instance to resolve the endpoint using the PHZ records, and the connection succeeds.
3. **Missing custom PHZ:** If no custom PHZ is created and `private_dns_enabled = true` is set, the AWS-managed hosted zone attaches only to the Hub VPC. Spoke VPC instances cannot resolve the DNS name and fail to connect.
4. **Associate PHZ with Spoke VPCs only:** Associating the custom PHZ exclusively with the Spoke VPCs resolves the issue and works as expected.
5. **DNS conflict on the Hub VPC:** Associating both the Hub and Spoke VPCs with the custom PHZ while `private_dns_enabled = true` causes a DNS domain conflict in the Hub VPC, because the Hub VPC attempts to associate with both the custom PHZ and the AWS-managed PHZ for the same domain name.