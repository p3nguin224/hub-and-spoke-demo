data "aws_ami" "ubuntu_private_instance_ami" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_ami" "al2023_private_instance_ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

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

# #############################################################
# # Frontend Private Instance 02
# #############################################################

# resource "aws_instance" "frontend_private_instance02" {
#   ami                    = data.aws_ami.al2023_private_instance_ami.id
#   instance_type          = var.fe_instance_type
#   subnet_id              = aws_subnet.frontend_private_subnet02.id
#   iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
#   vpc_security_group_ids = [aws_security_group.session_manager_sg.id]

#   tags = {
#     Name        = "${var.frontend_prefix}-private-instance02"
#     environment = "${var.frontend_environment}"
#   }
# }

# #############################################################
# # Frontend Private Instance 03
# #############################################################

# resource "aws_instance" "frontend_private_instance03" {
#   ami                    = data.aws_ami.al2023_private_instance_ami.id
#   instance_type          = var.fe_instance_type
#   subnet_id              = aws_subnet.frontend_private_subnet03.id
#   iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
#   vpc_security_group_ids = [aws_security_group.session_manager_sg.id]

#   tags = {
#     Name        = "${var.frontend_prefix}-private-instance03"
#     environment = "${var.frontend_environment}"
#   }
# }
