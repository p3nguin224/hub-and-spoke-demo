#############################################################
# Spoke 0 Private Instance 
#############################################################

resource "aws_instance" "spoke0-private-instance" {
  ami                    = data.aws_ami.al2023_private_instance_ami.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.spoke0_private_subnet.id
  iam_instance_profile   = aws_iam_instance_profile.ssm_s3_profile.name
  vpc_security_group_ids = [aws_security_group.spoke0_instances_sg.id]

  tags = {
    Name = "spoke0-private-instance"
  }
}

#############################################################
# Spoke 1 Private Instance 
#############################################################

resource "aws_instance" "spoke1-private-instance" {
  provider               = aws.tokyo-region
  ami                    = data.aws_ami.tokyo_al2023_private_instance_ami.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.spoke1_private_subnet.id
  iam_instance_profile   = aws_iam_instance_profile.ssm_s3_profile.name
  vpc_security_group_ids = [aws_security_group.spoke1_instances_sg.id]

  tags = {
    Name = "spoke1-private-instance"
  }
}
