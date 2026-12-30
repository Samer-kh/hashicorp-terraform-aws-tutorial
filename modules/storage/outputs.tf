output "bucket_name" {
  description = "The created bucket name"
  value       = aws_s3_bucket.my-static-site-bucket.bucket
}

output "bucket_tags" {
  description = "The created bucket's tags"
  value       = aws_s3_bucket.my-static-site-bucket.tags
}