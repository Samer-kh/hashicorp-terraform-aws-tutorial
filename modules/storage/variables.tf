variable "bucket_name" {
  type      = string
  default   = "my-bucket"
  sensitive = false
}

variable "tags" {
  description = "Tags applied to storage resources."
  type        = map(string)
}