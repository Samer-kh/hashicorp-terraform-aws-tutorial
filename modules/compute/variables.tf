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
  description = "Tags applied to compute resources."
  type        = map(string)
}

variable "instance_config" {
  description = "a map of instances configuration"
  type        = map(any)
  default = {
    instance-1 = {
      instance_type = "t2.micro"
      instance_tag  = "instance-1"
    }
  }
}

variable "script_path" {
  description = "the path for the script"
  type        = string
}

variable "folder_name" {
  description = "The folder name that will be created inside the EC2 instance"
  type        = string
  default     = "cute_cat"
}