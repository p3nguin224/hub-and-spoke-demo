# Hub & Spoke VPC Endpoint Sharing POC
Demo to test the SSM connection from Different Hub & Spoke VPC, with same region and different region.


### Architcure
Hub Region : Singapore (ap-southeast-1)  10.0.0.0/16
Spoke Region 0 : Singapore (ap-southeast-1)  10.10.0.0/16
Spoke Region 1 : Tokyo (ap-northeast-1)  172.16.0.0/16



### Archecture Diagram
- [View interactive diagram/notes on Excalidraw](https://link.excalidraw.com/l/1TvXUYpGodL/5VRmPGpfPpR)

## Installation Guide
### Install SessionManager Plugin on your laptop
```
https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html
```
```
curl "https://s3.amazonaws.com/session-manager-downloads/plugin/latest/mac_arm64/session-manager-plugin.pkg" -o "session-manager-plugin.pkg"
```
```
sudo installer -pkg session-manager-plugin.pkg -target /

sudo ln -s /usr/local/sessionmanagerplugin/bin/session-manager-plugin /usr/local/bin/session-manager-plugin
```
```
rm -rf session-manager-plugin.pkg 
```

### Terraform Outputs
```
Outputs:

instance_ids = {
  "instance01" = "i-099b099f9fd054ff1"
  "instance02" = "i-06d0a47c26bfafd3b"
}
s3_bucket = {
  "bucket_arn" = "arn:aws:s3:::frontend-bucket-37440698322dc332e779c10551"
  "bucket_name" = "frontend-bucket-37440698322dc332e779c10551"
}
session_manager_commands = {
  "instance01" = "aws ssm start-session --target i-099b099f9fd054ff1 --region ap-southeast-1"
  "instance02" = "aws ssm start-session --target i-06d0a47c26bfafd3b --region ap-southeast-1"
  "instance03" = "aws ssm start-session --target i-0d498470787b7b75d --region ap-southeast-1"
}
session_manager_role_arn = "arn:aws:iam::217767010505:role/frontend-session-manager-role"
vpc_endpoints = {
  "ec2_messages" = "vpce-084a6259c1ef258b6"
  "ssm" = "vpce-04863b52a98fa6a4f"
  "ssm_messages" = "vpce-0df1fe0ba239278f7"
}
```

## To Connect to your private EC2 instances
### To connect to private instance 01
```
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
### To connect to private instance 02
```
$ aws ssm start-session --target i-039a8df4d71a26720

Starting session with SessionId: sai@hellocloud.io-6fenrzlcba4qvag3ecg9gnipxi
$ 
$ 
$ ip addr
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: enX0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 9001 qdisc fq_codel state UP group default qlen 1000
    link/ether 06:09:dc:b6:8b:27 brd ff:ff:ff:ff:ff:ff
    inet 10.0.254.248/24 metric 100 brd 10.0.254.255 scope global dynamic enX0
       valid_lft 2494sec preferred_lft 2494sec
    inet6 fe80::409:dcff:feb6:8b27/64 scope link 
       valid_lft forever preferred_lft forever
```

### To access S3 bucket from instance
```
$ aws s3 ls s3://frontend-bucket-37440698322dc332e779c10551
```