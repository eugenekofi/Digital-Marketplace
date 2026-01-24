# Import existing resources to avoid conflicts
import {
  to = aws_key_pair.ec2_key
  id = "eugenekofi-key"
}

# Import existing target group
import {
  to = aws_lb_target_group.tg
  id = "arn:aws:elasticloadbalancing:us-west-2:603246038770:targetgroup/eugenekofi-tg/d5388b40edb49214"
}

# Import existing ALB security group
import {
  to = aws_security_group.alb_sg
  id = "sg-094e8d6bf01115ddc"
}

# Import existing EC2 security group
import {
  to = aws_security_group.E-comApp_sg
  id = "sg-0c38537d918af7c0b"
}