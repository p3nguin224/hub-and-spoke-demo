variable "s3_bucket_prefix" {
  description = "S3 bucket to share between regions"
  type        = string
  default     = "demo"
}

variable "instance_type" {
  description = "Instance type for EC2 private Instnaces"
  type        = string
  default     = "t3.nano"
}



#############################################################
# Singapore 
#############################################################
variable "singapore" {
  description = "variables to use for Singapore region"
  type = object({
    region       = string
    aws_profile  = string
    hub_prefix   = string
    spoke_prefix = string


    tags = map(string)
  })

  default = {
    region       = "ap-southeast-1"
    aws_profile  = "sgp-admin"
    hub_prefix   = "sgp-hub"
    spoke_prefix = "sgp-spoke"

    tags = {
      "Terraform" = "true"
      "Env"       = "test"
    }

  }

}


#############################################################
# Tokyo 
#############################################################
variable "tokyo" {
  description = "variables to use for Singapore region"
  type = object({
    region       = string
    aws_profile  = string
    hub_prefix   = string
    spoke_prefix = string

    tags = map(string)
  })

  default = {
    region       = "ap-northeast-1"
    aws_profile  = "jap-admin"
    hub_prefix   = "tky-hub"
    spoke_prefix = "tky-spoke"

    tags = {
      "Terraform" = "true"
      "Env"       = "test"
    }

  }

}
