# EC2 Instance for Node.js App

resource "aws_instance" "ubuntu" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  count                  = var.instance_count
  key_name               = var.keypair_name
  vpc_security_group_ids = [aws_security_group.E-comApp_sg.id]
  subnet_id              = split(",", data.aws_ssm_parameter.subnets.value)[0]

  user_data = file("${path.module}/ec2_user_data_script.sh")

  tags = {
    Name = var.instance_name
  }
}
