data "aws_ssm_parameter" "vpc_id" {
  name = "/redmine/tokyo/network/vpc-id"
}

data "aws_ssm_parameter" "public_subnet_1a_id" {
  name = "/redmine/tokyo/network/public-subnet-1a-id"
}

data "aws_ssm_parameter" "public_subnet_1c_id" {
  name = "/redmine/tokyo/network/public-subnet-1c-id"
}

data "aws_ssm_parameter" "alb_sg_id" {
  name = "/redmine/tokyo/network/alb-sg-id"
}

data "aws_ssm_parameter" "zone_id" {
  name = "/redmine/tokyo/base/zone-id"
}

data "aws_ssm_parameter" "certificate_arn" {
  name = "/redmine/tokyo/base/certificate-arn"
}