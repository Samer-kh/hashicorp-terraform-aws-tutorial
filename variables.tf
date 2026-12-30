variable "instance_type" {
  description = "The EC2 instance's type."
  type        = string
  default     = "t2.micro"
}

variable "instance_count" {
  description = "the number of instances"
  type        = number
  default     = 2
}

variable "tags" {
  description = "tags to insert to created ressources"
  type        = map(string)
  default = {
    environement = "local"
    project      = "testing variables"
  }

  validation {
    condition     = var.tags["environement"] == "local"
    error_message = "can't deploy an other env from local machine other then 'local'"
  }
  validation {
    condition     = length(regexall("[^a-zA-Z0-9-]", var.tags["project"])) == 0
    error_message = "nothing other then letters, number and hyphen is allowed"
  }
}

variable "bucket_name" {
  type      = string
  sensitive = false
}

variable "instance_config" {
  description = "a map of instances configuration"
  type        = map(any)
  default = {
    instance-1 = {
      instance_type = "t2.micro"
      instance_tag  = "instance-1"
    },
    instance-2 = {
      instance_type = "t2.micro"
      instance_tag  = "instance-2"
    }
  }
}