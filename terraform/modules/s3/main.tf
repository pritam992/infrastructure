resource "aws_s3_bucket" "demo" {
  bucket = var.s3_name

  tags = {
    owner       = "CloudMaster Academy"
    Environment = "Dev"
  }
}

# 2. Enable Versioning using the standalone resource
resource "aws_s3_bucket_versioning" "demo_versioning" {
  bucket = aws_s3_bucket.demo.id

  versioning_configuration {
    status = "Enabled"
  }
}

# 2. Tighten Public Access Controls
resource "aws_s3_bucket_public_access_block" "demo_public_access" {
  bucket = aws_s3_bucket.demo.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "demo_website" {
  bucket = aws_s3_bucket.demo.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_bucket_policy" "demo_public_read" {
  bucket = aws_s3_bucket.demo.id

  # Ensure public access is unblocked before applying the bucket policy
  depends_on = [aws_s3_bucket_public_access_block.demo_public_access]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.demo.arn}/*"
      }
    ]
  })
}