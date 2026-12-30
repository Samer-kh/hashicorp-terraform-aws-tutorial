output "instance_hostname" {
  description = "Private DNS name of the EC2 instance."
  value       = aws_instance.app_server.private_dns
  sensitive   = true
}

output "bucket_name" {
  description = "The created bucket name"
  value       = aws_s3_bucket.my-static-site-bucket.bucket
}

output "bucket_tags" {
  description = "The created bucket's tags"
  value       = aws_s3_bucket.my-static-site-bucket.tags
}