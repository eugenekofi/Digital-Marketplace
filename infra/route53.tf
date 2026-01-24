# Route 53 Setup
resource "aws_route53_record" "eugenekofi" {
  zone_id = data.aws_ssm_parameter.zone_id.value
  name    = var.domain_name
  type    = "A"

  alias {
    name                   = aws_lb.eugenekofi_alb.dns_name
    zone_id                = aws_lb.eugenekofi_alb.zone_id
    evaluate_target_health = true
  }
}
