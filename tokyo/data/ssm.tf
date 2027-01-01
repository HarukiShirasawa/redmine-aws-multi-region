data "aws_ssm_parameter" "data_subnet_1a_id" {
  name = "/redmine/tokyo/network/data-subnet-1a-id"
}

data "aws_ssm_parameter" "data_subnet_1c_id" {
  name = "/redmine/tokyo/network/data-subnet-1c-id"
}

data "aws_ssm_parameter" "rds_sg_id" {
  name = "/redmine/tokyo/network/rds-sg-id"
}

data "aws_ssm_parameter" "efs_sg_id" {
  name = "/redmine/tokyo/network/efs-sg-id"
}