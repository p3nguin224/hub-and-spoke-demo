# Hub & Spoke Assignment notes

Git : 

[p3nguin224/hub-and-spoke-demo at more-vpc](https://github.com/p3nguin224/hub-and-spoke-demo/tree/more-vpc)

Diagram:

Test : [https://link.excalidraw.com/l/1TvXUYpGodL/5VRmPGpfPpR](https://link.excalidraw.com/l/1TvXUYpGodL/5VRmPGpfPpR)

PoC : [https://link.excalidraw.com/l/1TvXUYpGodL/7HCuurT9h5o](https://link.excalidraw.com/l/1TvXUYpGodL/7HCuurT9h5o)

#### Errors Encounters 1

```bash
│ Error: creating EC2 Instance: operation error EC2: RunInstances, https response error StatusCode: 400, RequestID: 1bf62e5f-8144-43c4-b679-68058cadf931, api error InvalidAMIID.NotFound: The image id '[ami-066ec1f9ffe18311d]' does not exist
```

EC2 Amazon linux AMI id is different based of region even though same ID.

**Every AWS region maintains its own isolated catalog of AMIs**, and each copy gets a **completely different AMI ID**.

```bash
│ Error: creating Route53 Hosted Zone (ssm.ap-northeast-1.amazonaws.com): operation error Route 53: CreateHostedZone, https response error StatusCode: 400, RequestID: 3936dc26-041d-4b51-b1c8-44f420db6218, InvalidVPCId: The VPC: vpc-0133d0ae2911bc6fc in region ap-southeast-1 that you provided is not authorized to make the association.
```

Route 53 **is** a global AWS service, and you **can** associate a private hosted zone with a VPC in another region (within the same partition). But error happens when the region of vpc which is about to associated to the Zone is different from caller region.

**Initial zone creation (`CreateHostedZone`):** When you create a private hosted zone and pass `vpc` blocks directly inside `aws_route53_zone`, Route 53 expects any VPC listed inline at creation time to align with that call's region context

Use provider, changing caller region for both case to solve problem

---

#### Errors Encounters 2

Using `private_dns_enabled = true` during s3 interface endpoint cause this error.

```bash
│ Error: creating EC2 VPC Endpoint (com.amazonaws.ap-southeast-1.s3): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 400, RequestID: f178f8ce-8cf6-4ee8-b211-390d8fff274e, api error InvalidParameter: To set PrivateDnsOnlyForInboundResolverEndpoint to true, the VPC vpc-0c692ef5cc2d478df must have a Gateway endpoint for the service.
```

When you create an **Interface** VPC endpoint for **Amazon S3** with `private_dns_enabled = true`, AWS defaults an internal setting (`PrivateDnsOnlyForInboundResolverEndpoint`) to `true`. 
AWS requires an **S3 Gateway endpoint** to already exist in the VPC before it allows that default behavior.

**What `PrivateDnsOnlyForInboundResolverEndpoint = true` Means**

With this setting enabled (the default for S3 Interface endpoints with private DNS):

1. **DNS queries from inside the VPC** resolve to public/gateway-routed S3 addresses so in-VPC workloads continue using the Gateway endpoint.
2. **DNS queries coming through a Route 53 Inbound Resolver endpoint** resolve to the Interface endpoint's private IP addresses.

Because AWS's default assumes you want in-VPC S3 traffic to keep using a Gateway endpoint while external/inbound-resolver traffic uses the Interface endpoint.
But if there is no S3 Gateway endpoint exists in yet, above error occur.

#### Solution

Set `private_dns_only_for_inbound_resolver_endpoint = false` during s3 interface endpoint creation.

```bash
private_dns_enabled = true

  dns_options {
    private_dns_only_for_inbound_resolver_endpoint = false
  }
```

---

#### Errors Encounters 3

```bash
│ Error: waiting for EC2 VPC Endpoint (com.amazonaws.ap-southeast-1.ssm) create: unexpected state 'failed', wanted target 'available, pendingacceptance'. last error: ConflictingDomainExists: private-dns-enabled cannot be set because there is already a conflicting DNS domain for ssm.ap-southeast-1.amazonaws.com in the VPC vpc-0f2f1f53b945e1053
```

OR

```bash
│ Error: creating Route53 Hosted Zone (ssm.ap-southeast-1.amazonaws.com): operation error Route 53: CreateHostedZone, https response error StatusCode: 400, RequestID: 346fe821-b3ec-4e40-9e21-799f2b472f02, ConflictingDomainExists: The VPC vpc-0f2f1f53b945e1053 in region ap-southeast-1 has already been associated with the hosted zone Z04374642JA4NYKO9OMTZ with the same domain name.
```

Above Error is occurred depending on which one is created first.

If both Hub and spoke VPC is associated with PHZ, and try to use `"private_dns_enabled = true"`, conflicting DNS domain will occur at Hub VPC.
Because hub vpc is trying to associated with both self-made PHZ and AWS managed PHZ,
where both have same domain names.

#### Solution

One zone must be removed.
As `"private_dns_enabled = true"`,make Hosted Zone within endpoint VPC, spoke VPC won’t be able to resolve name either way so  set `"private_dns_enabled = false”`

Or do not associated self-made PHZ at the HUB VPC. 

---

#### Errors Encounters 4

First VPC associations are removed when I tried to associate with `aws_route53_zone_association` resource later (for s3 access to other vpc)

```hcl
resource "aws_route53_zone" "sgp_phz_zones" {
  for_each = local.sgp_zones
  name     = each.value

  # spoke1_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_id
  }

  # spoke2_vpc_association
  vpc {
    vpc_id = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_id
  }

  lifecycle {
    ignore_changes = [vpc]
  }
}

resource "aws_route53_zone_association" "vpc_zone_association_s3_to_tky_spoke1" {
  zone_id    = aws_route53_zone.sgp_phz_zones["s3"].zone_id
  vpc_id     = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_id
  vpc_region = var.tokyo.region
}
```

#### Solution

`lifecycle` rule to ignore vpc is added so when new vpc association is occurred, the original vpc associations get ignored, instead of being overwrited.

ref : 

https://docs.aws.amazon.com/AmazonS3/latest/userguide/privatelink-interface-endpoints.html#private-dns

https://docs.aws.amazon.com/general/latest/gr/ssm.html

https://docs.aws.amazon.com/vpc/latest/privatelink/aws-services-privatelink-support.html