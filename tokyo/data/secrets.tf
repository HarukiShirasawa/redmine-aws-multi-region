resource "aws_secretsmanager_secret" "db_admin" {
  name        = "redmine-tokyo-db-admin"
  description = "Admin credentials for Redmine MySQL"

  # 学習用に毎日destroyするため。実際の本番では7〜30日にする
  recovery_window_in_days = 0
}