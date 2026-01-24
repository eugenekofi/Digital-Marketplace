# Remove resources that are no longer needed
removed {
  from = local_file.private_key

  lifecycle {
    destroy = false
  }
}

# Remove old EC2 security group if it exists in state
removed {
  from = aws_security_group.E-comApp_sg

  lifecycle {
    destroy = false
  }
}