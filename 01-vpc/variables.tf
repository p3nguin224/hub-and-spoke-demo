#############################################################
# Singapore 
#############################################################
variable "singapore" {
  description = "variables to use for Singapore region"
  type = object({
    region      = string
    aws_profile = string

    hub_vpc = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    spoke_vpc1 = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    spoke_vpc2 = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    tags = map(string)
  })

  default = {
    region      = "ap-southeast-1"
    aws_profile = "sgp-admin"
    hub_vpc = {
      name                  = "singapore-hub-vpc"
      cidr                  = "10.0.0.0/16"
      private_subnets_names = ["hub-private-subnet-0", "hub-private-subnet-1", "hub-private-subnet-2"]
      private_subnets_cidr  = ["10.0.100.0/24", "10.0.101.0/24", "10.0.102.0/24"]
    }

    spoke_vpc1 = {
      name                  = "singapore-spoke1-vpc"
      cidr                  = "10.10.0.0/16"
      private_subnets_names = ["spoke1-private-subnet"]
      private_subnets_cidr  = ["10.10.100.0/24"]
    }

    spoke_vpc2 = {
      name                  = "singapore-spoke2-vpc"
      cidr                  = "10.20.0.0/16"
      private_subnets_names = ["spoke2-private-subnet"]
      private_subnets_cidr  = ["10.20.100.0/24"]
    }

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

    hub_vpc = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    spoke_vpc1 = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    spoke_vpc2 = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    tags = map(string)
  })

  default = {
    region      = "ap-northeast-1"
    aws_profile = "jap-admin"
    hub_vpc = {
      name                  = "tokyo-hub-vpc"
      cidr                  = "172.16.0.0/16"
      private_subnets_names = ["hub-private-subnet-0", "hub-private-subnet-1", "hub-private-subnet-2"]
      private_subnets_cidr  = ["172.16.100.0/24", "172.16.101.0/24", "172.16.102.0/24"]
    }

    spoke_vpc1 = {
      name                  = "tokyo-spoke1-vpc"
      cidr                  = "172.17.0.0/16"
      private_subnets_names = ["spoke1-private-subnet"]
      private_subnets_cidr  = ["172.17.100.0/24"]
    }

    spoke_vpc2 = {
      name                  = "tokyo-spoke2-vpc"
      cidr                  = "172.18.0.0/16"
      private_subnets_names = ["spoke2-private-subnet"]
      private_subnets_cidr  = ["172.18.100.0/24"]
    }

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

    hub_vpc = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    spoke_vpc1 = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    spoke_vpc2 = object({
      name                  = string
      cidr                  = string
      private_subnets_names = list(string)
      private_subnets_cidr  = list(string)
    })

    tags = map(string)
  })

  default = {
    region      = "eu-west-1"
    aws_profile = "irl-admin"
    hub_vpc = {
      name                  = "ireland-hub-vpc"
      cidr                  = "10.100.0.0/16"
      private_subnets_names = ["hub-private-subnet-0", "hub-private-subnet-1", "hub-private-subnet-2"]
      private_subnets_cidr  = ["10.100.100.0/24", "10.100.101.0/24", "10.100.102.0/24"]
    }

    spoke_vpc1 = {
      name                  = "ireland-spoke1-vpc"
      cidr                  = "10.101.0.0/16"
      private_subnets_names = ["spoke1-private-subnet"]
      private_subnets_cidr  = ["10.101.100.0/24"]
    }

    spoke_vpc2 = {
      name                  = "ireland-spoke2-vpc"
      cidr                  = "10.102.0.0/16"
      private_subnets_names = ["spoke2-private-subnet"]
      private_subnets_cidr  = ["10.102.100.0/24"]
    }

    tags = {
      "Terraform" = "true"
      "Env"       = "test"
    }

  }

}

