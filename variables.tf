variable "instance_type" {
  type        = string
  description = "ec2 instance type"
  default     = "t3.micro"
}

variable "aws_profile" {
  type        = string
  description = "AWS profile to use"
}

#############################################################
# Hub VPC Variables
#############################################################
variable "aws_region" {
  type        = string
  description = "AWS Region to create resources"
  default     = "ap-southeast-1"
}

variable "hub_vpc_address_space" {
  type        = string
  description = "Hub VPC CIDR Range"
  default     = "10.0.0.0/16"
}

variable "hub_private_subnet_space" {
  type        = string
  description = "Hub private subnet CIDR Range"
  default     = "10.0.100.0/24"
}


#############################################################
# Spoke VPC 0 Variables
#############################################################
variable "spoke0_vpc_address_space" {
  type        = string
  description = "spoke VPC 0 CIDR Range"
  default     = "10.10.0.0/16"
}

variable "spoke0_private_subnet_space" {
  type        = string
  description = "spoke0 private subnet CIDR Range"
  default     = "10.10.100.0/24"
}


#############################################################
# Spoke VPC 1 Variables
#############################################################

variable "aws_region_1" {
  type        = string
  description = "Another AWS Region to create resources"
  default     = "ap-northeast-1"
}

variable "spoke1_vpc_address_space" {
  type        = string
  description = "spoke VPC 0 CIDR Range"
  default     = "172.16.0.0/16"
}

variable "spoke1_private_subnet_space" {
  type        = string
  description = "spoke0 private subnet CIDR Range"
  default     = "172.16.100.0/24"
}


#############################################################
# Spoke VPC 2 Variables
#############################################################

variable "aws_region_2" {
  type        = string
  description = "Another AWS Region to create resources"
  default     = "eu-west-1"
}

#############################################################
# S3 Variables
#############################################################
variable "s3_bucket_name" {
  type        = string
  description = "S3 Bucket prefix"
  default     = "hub-spoke-demo"
}
