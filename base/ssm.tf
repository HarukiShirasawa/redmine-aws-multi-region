resource "aws_ssm_parameter" "zone_id" {
  name  = "/redmine/tokyo/base/zone-id"
  type  = "String"
  value = aws_route53_zone.main.zone_id
}

resource "aws_ssm_parameter" "certificate_arn" {
  name  = "/redmine/tokyo/base/certificate-arn"
  type  = "String"
  value = aws_acm_certificate.main.arn
}