locals {
  sgp_spoke_instanes_info = {
    spoke1 = {
      subnet_ids = data.terraform_remote_state.vpc.outputs.singapore_spoke1_vpc_private_subnets_id
      sgp_id     = aws_security_group.sgp_spoke1_instance_sg.id
    }
    spoke2 = {
      subnet_ids = data.terraform_remote_state.vpc.outputs.singapore_spoke2_vpc_private_subnets_id
      sgp_id     = aws_security_group.sgp_spoke2_instance_sg.id
    }
  }

  tky_spoke_instanes_info = {
    spoke1 = {
      subnet_ids = data.terraform_remote_state.vpc.outputs.tokyo_spoke1_vpc_private_subnets_id
      tky_id     = aws_security_group.tky_spoke1_instance_sg.id
    }
    spoke2 = {
      subnet_ids = data.terraform_remote_state.vpc.outputs.tokyo_spoke2_vpc_private_subnets_id
      tky_id     = aws_security_group.tky_spoke2_instance_sg.id
    }
  }

  irl_spoke_instanes_info = {
    spoke1 = {
      subnet_ids = data.terraform_remote_state.vpc.outputs.ireland_spoke1_vpc_private_subnets_id
      irl_id     = aws_security_group.irl_spoke1_instance_sg.id
    }
    spoke2 = {
      subnet_ids = data.terraform_remote_state.vpc.outputs.ireland_spoke2_vpc_private_subnets_id
      irl_id     = aws_security_group.irl_spoke2_instance_sg.id
    }
  }



}

#############################################################
# singapore
#############################################################
resource "aws_instance" "sgp_spoke-private-instances" {
  depends_on             = [aws_route53_record.sgp_phz_endpoint_records]
  for_each               = local.sgp_spoke_instanes_info
  ami                    = data.aws_ami.sgp_al2023_private_instance_ami.id
  instance_type          = var.instance_type
  subnet_id              = each.value.subnet_ids[0]
  iam_instance_profile   = aws_iam_instance_profile.ssm_s3_profile.name
  vpc_security_group_ids = [each.value.sgp_id]

  tags = {
    Name = "${each.key}-private-instance"
  }
}





#############################################################
# tokyo
#############################################################
resource "aws_instance" "tky_spoke-private-instances" {
  depends_on             = [aws_route53_record.tky_phz_endpoint_records]
  provider               = aws.tokyo-provider
  for_each               = local.tky_spoke_instanes_info
  ami                    = data.aws_ami.tokyo_al2023_private_instance_ami.id
  instance_type          = var.instance_type
  subnet_id              = each.value.subnet_ids[0]
  iam_instance_profile   = aws_iam_instance_profile.ssm_s3_profile.name
  vpc_security_group_ids = [each.value.tky_id]

  tags = {
    Name = "${each.key}-private-instance"
  }
}


#############################################################
# ireland
#############################################################
resource "aws_instance" "irl_spoke-private-instances" {
  depends_on             = [aws_route53_record.irl_phz_endpoint_records]
  provider               = aws.ireland-provider
  for_each               = local.irl_spoke_instanes_info
  ami                    = data.aws_ami.ireland_al2023_private_instance_ami.id
  instance_type          = var.instance_type
  subnet_id              = each.value.subnet_ids[0]
  iam_instance_profile   = aws_iam_instance_profile.irl_ssm_s3_profile.name
  vpc_security_group_ids = [each.value.irl_id]

  tags = {
    Name = "${each.key}-private-instance"
  }
}
