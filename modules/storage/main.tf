resource "aws_s3_bucket" "my-static-site-bucket" {
  bucket = local.bucket_name
  tags   = merge(var.tags, local.required_tags)
}

resource "aws_s3_bucket_public_access_block" "bucket_access" {
  bucket                  = aws_s3_bucket.my-static-site-bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}