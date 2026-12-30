variable "tags" {
  description = "Tags applied to resources created by the modules."
  type = object({
    environement = string
    project      = string
  })

  validation {
    condition     = var.tags.environement == "local"
    error_message = "can't deploy an other env from local machine other then 'local'"
  }

  validation {
    condition     = length(regexall("[^a-zA-Z0-9-]", var.tags.project)) == 0
    error_message = "nothing other then letters, number and hyphen is allowed"
  }
}