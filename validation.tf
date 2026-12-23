module "assert_same_account" {
  source        = "Invicton-Labs/assertion/null"
  version       = "~>0.3.0"
  condition     = var.bucket_a_module.account_id == var.bucket_b_module.account_id
  error_message = "Replication may only be configured with this module for two buckets in the same AWS account."
}

module "assert_bucket_a_no_aws_managed_kms" {
  source        = "Invicton-Labs/assertion/null"
  version       = "~>0.3.0"
  condition     = !var.bucket_a_module.uses_aws_managed_kms
  error_message = "If bucket A uses SSE-KMS, it must use a customer-managed key (not AWS-managed)."
}

module "assert_bucket_b_no_aws_managed_kms" {
  source        = "Invicton-Labs/assertion/null"
  version       = "~>0.3.0"
  condition     = !var.bucket_b_module.uses_aws_managed_kms
  error_message = "If bucket B uses SSE-KMS, it must use a customer-managed key (not AWS-managed)."
}
