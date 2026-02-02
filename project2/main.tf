resource "aws_s3_bucket" "s3_bucket_vin" {
  bucket = "${var.project_name}-s3-bucket"

  tags = {
    Name        = "Project 2 vin"
    Environment = "Dev"
  }
}

# Enable static website hosting
resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.s3_bucket_vin.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# Disable "Block Public Access" so bucket policy can make objects public
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.s3_bucket_vin.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = false
  restrict_public_buckets = false
}

# Upload website files
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.s3_bucket_vin.id
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
}

resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.s3_bucket_vin.id
  key          = "error.html"
  source       = "error.html"
  content_type = "text/html"
}

# Bucket policy: allow public read ONLY for objects
resource "aws_s3_bucket_policy" "public_read" {
  depends_on = [aws_s3_bucket_public_access_block.public_access]

  bucket = aws_s3_bucket.s3_bucket_vin.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.s3_bucket_vin.arn}/*"
      }
    ]
  })
}
