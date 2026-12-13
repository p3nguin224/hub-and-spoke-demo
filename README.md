# Hub-and-Spoke: Centralized VPC Endpoints (Cross-Region and Cross-Account)
 
A Terraform proof of concept that reaches **private EC2 instances with AWS Systems Manager (SSM)** and a **shared S3 bucket** through interface VPC endpoints kept in hub VPCs. No internet gateway, NAT gateway or SSH key is used.
 
## Architecture
 
![Hub-and-spoke cross-region architecture](assets/hub-spoke-cross-region-architecture.png)
 
Each region has one hub VPC and two spoke VPCs.
 
| Account | Region | Hub VPC | Spoke 1 VPC | Spoke 2 VPC |
| :--- | :--- | :--- | :--- | :--- |
| 1 | Singapore (`ap-southeast-1`) | `10.0.0.0/16` | `10.10.0.0/16` | `10.20.0.0/16` |
| 1 | Tokyo (`ap-northeast-1`) | `172.16.0.0/16` | `172.17.0.0/16` | `172.18.0.0/16` |
| 2 | Ireland (`eu-west-1`) | `10.100.0.0/16` | `10.101.0.0/16` | `10.102.0.0/16` |
 
### How it works
 
1. **Endpoints live in the hubs.** Each hub has interface endpoints for `ssm`, `ssmmessages`, `ec2messages` and `s3`, with `private_dns_enabled = false`.
2. **Private Hosted Zones (PHZs) handle DNS.** Route 53 zones named after the AWS services point to the hub endpoints and are associated with the spoke VPCs.
3. **VPC peering carries the traffic.** Each spoke is peered with its regional hub. Security groups allow HTTPS (443) only.
4. **S3 is shared from Singapore.** Two remote spokes also peer with the Singapore hub and are associated with its S3 zone:
   - Tokyo Spoke 1 (cross-region)
   - Ireland Spoke 2 (cross-region and cross-account)
 
### What each instance can reach
 
| Instance | SSM (through its regional hub) | Shared S3 bucket |
| :--- | :---: | :---: |
| Singapore Spoke 1 and 2 | ✅ | ✅ |
| Tokyo Spoke 1 | ✅ | ✅ |
| Tokyo Spoke 2 | ✅ | ❌ |
| Ireland Spoke 1 | ✅ | ❌ |
| Ireland Spoke 2 | ✅ | ✅ |
 
## Project Structure
 
```text
.
├── 01-vpc/                  # 9 VPCs and their private subnets
├── 02-peering/              # VPC peering connections and routes
├── 03-endpoints-computes/   # Endpoints, DNS, security groups, IAM, EC2, S3
├── assets/                  # Architecture diagram
└── notes.md                 # Errors encountered and how they were solved
```
 
## Prerequisites
 
- [Terraform CLI](https://developer.hashicorp.com/terraform/install)
- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- [Session Manager plugin](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html)
- Two AWS accounts and these three CLI profiles:
 
| Profile | Account | Default use |
| :--- | :--- | :--- |
| `sgp-admin` | Account 1 | Singapore |
| `jap-admin` | Account 1 | Tokyo |
| `irl-admin` | Account 2 | Ireland |
 
Profile names, regions and CIDR blocks are set in each folder's `variables.tf`. If you change one, check the other folders too.
 
## Deployment
 
> **Cost warning:** this creates 12 interface endpoints (each across three subnets) and 6 EC2 instances, plus cross-region traffic. Destroy the resources when you finish testing.
 
The folders share data through **local state files**, so apply them in order.
 
```bash
git clone -b features/cross-region-endpoints https://github.com/p3nguin224/hub-and-spoke-demo.git
cd hub-and-spoke-demo
```
 
**Step 1: Create the VPCs**
 
```bash
cd 01-vpc
terraform init
terraform apply
```
 
**Step 2: Create the peering connections and routes**
 
```bash
cd ../02-peering
terraform init
terraform apply
```
 
**Step 3: Create the endpoints, DNS, instances and S3 bucket**
 
```bash
cd ../03-endpoints-computes
terraform init
terraform apply
```
 
## Testing
 
Run these from the `03-endpoints-computes` folder.
 
### 1. Get the connection commands
 
```bash
terraform output instance_ids
terraform output s3_bucket
```
 
### 2. Connect to a private instance
 
Copy a command from `instance_ids`, then add the matching `--profile`:
 
```bash
aws ssm start-session --target <instance-id> --region ap-southeast-1 --profile sgp-admin
```
 
New instances can take a few minutes to appear in Systems Manager.
 
### 3. Check DNS from inside the instance
 
```bash
dig ssm.ap-southeast-1.amazonaws.com
```
 
On a Singapore instance, the result should be a private IP in the hub range (`10.0.x.x`). On other instances, use that region's name.
 
### 4. Access the shared bucket
 
On an instance marked ✅ for S3:
 
```bash
aws s3 ls s3://<bucket-name> --region ap-southeast-1
 
echo "hello from spoke" > test.txt
aws s3 cp test.txt s3://<bucket-name>/ --region ap-southeast-1
```
 
Keep `--region ap-southeast-1`, including on Tokyo and Ireland instances, because the bucket is in Singapore.
 
## Key Learnings
 
- **Use the standard service DNS name.** The endpoint's TLS certificate must match the name the client calls, so the PHZ uses the AWS service domain.
- **Turn off endpoint private DNS.** With `private_dns_enabled = false`, the custom PHZ controls name resolution.
- **Avoid duplicate zones.** A VPC cannot use both the AWS-managed private DNS zone and your own PHZ for the same domain.
- **S3 needs a wildcard record.** `*.s3.ap-southeast-1.amazonaws.com` lets bucket hostnames resolve to the endpoint.
- **Cross-account zone association needs authorization.** Use `aws_route53_vpc_association_authorization` before associating the Ireland VPC.
- **Protect later associations.** `ignore_changes = [vpc]` stops the zone resource from removing VPCs added by `aws_route53_zone_association`.
 
See [notes.md](notes.md) for the full error messages and fixes.
 
## Cleanup
 
Destroy in **reverse order**:
 
```bash
# from 03-endpoints-computes
terraform destroy
 
cd ../02-peering
terraform destroy
 
cd ../01-vpc
terraform destroy
```
 
The S3 bucket has `force_destroy = true`, so its files are **deleted** along with it.