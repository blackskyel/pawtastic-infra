# 00-common

This folder contains shared Terraform resources used by other projects (e.g. an S3 bucket that stores provider lock/state or other shared artifacts).

## Consuming `bucket_full_name` from another project

If you deploy the resources in this folder and store the state in a remote backend (for example S3), you can read the computed `bucket_full_name` output from another Terraform configuration using `terraform_remote_state`.

Example (in the other project's Terraform):

```hcl
data "terraform_remote_state" "common" {
  backend = "s3"
  config = {
    bucket = "the-state-bucket-containing-common-state" # where the remote state is stored
    key    = "00-common/terraform.tfstate"               # path/key for the state file
    region = "us-east-1"
  }
}

locals {
  provider_bucket = data.terraform_remote_state.common.outputs.bucket_full_name
}

# use local.provider_bucket wherever you need the bucket name
```

Notes
- Ensure the S3 backend where `00-common` state is stored is accessible to the consuming project (IAM permissions).
- If you use a different backend for `00-common`, adapt `data.terraform_remote_state` accordingly.
- Run `terraform init` in the consuming project after configuring the remote state.
