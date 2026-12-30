output "instance_hostname" {
  description = "Private DNS name of the EC2 instance."
  value       = { for p in sort(keys(var.instance_config)) : p => aws_instance.app_server[p].private_dns }
  sensitive   = false
}

output "bucket_name" {
  description = "The created bucket name"
  value       = aws_s3_bucket.my-static-site-bucket.bucket
}

output "bucket_tags" {
  description = "The created bucket's tags"
  value       = aws_s3_bucket.my-static-site-bucket.tags
}

output "available_azs" {
  description = "availbale azs in the region"
  value       = data.aws_availability_zones.available.names
}