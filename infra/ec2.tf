# EC2 Instance for Node.js App

resource "aws_instance" "ubuntu" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  count                  = var.instance_count
  key_name               = var.keypair_name
  vpc_security_group_ids = [aws_security_group.E-comApp_sg.id]
  subnet_id              = split(",", data.aws_ssm_parameter.subnets.value)[0]
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name

  user_data = file("${path.module}/ec2_react_user_data.sh")

  tags = {
    Name = var.instance_name
  }
}
