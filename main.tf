provider "aws" {
  region  = "eu-west-1"
  profile = "IamTerraformUser"
}

resource "random_pet" "name" {

}

module "compute" {
  source      = "./modules/compute"
  tags        = var.tags
  script_path = "./utils/create_folder.ksh"
}

module "storage" {
  source = "./modules/storage"
  tags   = var.tags
}

moved {
  from = aws_s3_bucket.my-static-site-bucket
  to   = module.storage.aws_s3_bucket.my-static-site-bucket
}

moved {
  from = aws_s3_bucket_public_access_block.bucket_access
  to   = module.storage.aws_s3_bucket_public_access_block.bucket_access
}

moved {
  from = aws_instance.app_server
  to   = module.compute.aws_instance.app_server
}

moved {
  from = aws_security_group.sg-group
  to   = module.compute.aws_security_group.sg-group
}

check "deployment_check" {
  assert {
    condition     = length(module.compute.instance_hostname) > 0 && module.storage.bucket_name != ""
    error_message = "The deployment must include at least one compute instance and a storage bucket."
  }
}

