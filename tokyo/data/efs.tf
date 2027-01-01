resource "aws_efs_file_system" "main" {
  encrypted        = true
  performance_mode = "generalPurpose"
  throughput_mode  = "elastic"

  # 30日開かれない添付は、安い置き場所へ
  lifecycle_policy {
    transition_to_ia = "AFTER_30_DAYS"
  }

  tags = {
    Name = "redmine-tokyo-efs"
  }
}

resource "aws_efs_backup_policy" "main" {
  file_system_id = aws_efs_file_system.main.id

  backup_policy {
    status = "ENABLED"
  }
}

resource "aws_efs_mount_target" "data_1a" {
  file_system_id  = aws_efs_file_system.main.id
  subnet_id       = data.aws_ssm_parameter.data_subnet_1a_id.insecure_value
  security_groups = [data.aws_ssm_parameter.efs_sg_id.insecure_value]
}

resource "aws_efs_mount_target" "data_1c" {
  file_system_id  = aws_efs_file_system.main.id
  subnet_id       = data.aws_ssm_parameter.data_subnet_1c_id.insecure_value
  security_groups = [data.aws_ssm_parameter.efs_sg_id.insecure_value]
}

resource "aws_efs_file_system_policy" "main" {
  file_system_id = aws_efs_file_system.main.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowViaMountTarget"
        Effect    = "Allow"
        Principal = { AWS = "*" }
        Action = [
          "elasticfilesystem:ClientMount",
          "elasticfilesystem:ClientWrite",
          "elasticfilesystem:ClientRootAccess",
        ]
        Resource  = aws_efs_file_system.main.arn
        Condition = { Bool = { "elasticfilesystem:AccessedViaMountTarget" = "true" } }
      },
      {
        Sid       = "DenyUnencryptedTransport"
        Effect    = "Deny"
        Principal = { AWS = "*" }
        Action    = "*"
        Resource  = aws_efs_file_system.main.arn
        Condition = { Bool = { "aws:SecureTransport" = "false" } }
      },
      {
        Sid       = "DenyNonVpcEndpoint"
        Effect    = "Deny"
        Principal = { AWS = "*" }
        Action    = "elasticfilesystem-endpoint:*"
        Resource  = aws_efs_file_system.main.arn
      },
    ]
  })
}