#############################################################
# Singapore 
#############################################################
variable "singapore" {
  description = "variables to use for Singapore region"
  type = object({
    region      = string
    aws_profile = string

    tags = map(string)
  })

  default = {
    region      = "ap-southeast-1"
    aws_profile = "sgp-admin"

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
    region      = string
    aws_profile = string

    tags = map(string)
  })

  default = {
    region      = "ap-northeast-1"
    aws_profile = "jap-admin"

    tags = {
      "Terraform" = "true"
      "Env"       = "test"
    }

  }

}


#############################################################
# Ireland
#############################################################
variable "ireland" {
  description = "variables to use for Singapore region"
  type = object({
    region      = string
    aws_profile = string

    tags = map(string)
  })

  default = {
    region      = "eu-west-1"
    aws_profile = "irl-admin"

    tags = {
      "Terraform" = "true"
      "Env"       = "test"
    }

  }

}
