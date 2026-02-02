resource "aws_iam_user" "my_iam_user" {
  name = var.iam_user_name

  tags = {
    Name = "${var.project_name}-iam-user"
  }
}

resource "aws_iam_user_policy" "s3_read_policy_attach" {
  name = "S3ReadOnlyPolicy"
  user = aws_iam_user.my_iam_user.name
  policy = var.s3_read_policy
}

resource "aws_iam_access_key" "access_key" {
  user = aws_iam_user.my_iam_user.name
}
