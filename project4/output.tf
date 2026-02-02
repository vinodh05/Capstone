output "iam_user_name" {
  value = aws_iam_user.my_iam_user.name
}

output "iam_access_key_id" {
  value = aws_iam_access_key.access_key.id
}

output "iam_secret_access_key" {
  value     = aws_iam_access_key.access_key.secret
  sensitive = true
}