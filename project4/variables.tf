variable "aws_region" {
  type = string
  default = "ap-south-2"
}

variable "project_name" {
  type = string
  default = "vin-project4"
}

variable "iam_user_name" {
  type = string
  default = "iam-vinodh05"
}

variable "s3_read_policy" {
  type = string
  default = <<EOF
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "S3ReadOnlyAccess",
        "Effect": "Allow",
        "Action": [
          "s3:ListBucket",
          "s3:GetObject"
        ],
        "Resource": [
          "arn:aws:s3:::*",
          "arn:aws:s3:::*/*"
        ]
      }
    ]
  }
  EOF
}
