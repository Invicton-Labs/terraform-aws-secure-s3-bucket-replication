variable "bucket_a_module" {
  description = "The Invicton-Labs/secure-s3-bucket/aws module that was used to create bucket A."
  type = object({
    name       = string
    region     = string
    account_id = string
    bucket = object({
      id  = string
      arn = string
    })
    kms_key_arn                      = string
    outbound_replication_policy_json = string
    inbound_replication_policy_json  = string
    complete                         = bool
    versioned                        = bool
    encryption_algorithm             = string
    uses_aws_managed_kms             = bool
  })
  nullable = false
  validation {
    condition     = var.bucket_a_module.versioned
    error_message = "Bucket A must be versioned for replication to work."
  }
}

variable "bucket_b_module" {
  description = "The Invicton-Labs/secure-s3-bucket/aws module that was used to create bucket B."
  type = object({
    name       = string
    region     = string
    account_id = string
    bucket = object({
      id  = string
      arn = string
    })
    kms_key_arn                      = string
    outbound_replication_policy_json = string
    inbound_replication_policy_json  = string
    complete                         = bool
    versioned                        = bool
    encryption_algorithm             = string
    uses_aws_managed_kms             = bool
  })
  nullable = false
  validation {
    condition     = var.bucket_b_module.versioned
    error_message = "Bucket B must be versioned for replication to work."
  }
}

variable "replicate_a_to_b" {
  description = "Whether to replicate objects from bucket A to bucket B."
  type        = bool
  nullable    = false
}

variable "replicate_b_to_a" {
  description = "Whether to replicate objects from bucket B to bucket A."
  type        = bool
  nullable    = false
}

variable "a_to_b_rules" {
  description = "A list of rules for replicating objects from bucket A to bucket B, ordered by descending priority. If none are provided, it will default to replicating everything, including delete markers and replica modifications."
  type = list(object({
    id                        = string
    delete_marker_replication = bool
    replica_modifications     = bool
    prefix                    = string
    tags                      = map(string)
    replication_time          = number
    event_threshold           = number
    storage_class             = string
  }))
  default = [
    {
      id                        = "Terraform_Invicton-Labs/aws-secure-s3-bucket-replication/aws_default"
      delete_marker_replication = true
      replica_modifications     = true
      prefix                    = null
      tags                      = null
      replication_time          = null
      event_threshold           = null
      storage_class             = null
    }
  ]
  nullable = false
}

variable "b_to_a_rules" {
  description = "A list of rules for replicating objects from bucket B to bucket A, ordered by descending priority. If none are provided, it will default to replicating everything, including delete markers and replica modifications."
  type = list(object({
    id                        = string
    delete_marker_replication = bool
    replica_modifications     = bool
    prefix                    = string
    tags                      = map(string)
    replication_time          = number
    event_threshold           = number
    storage_class             = string
  }))
  default = [
    {
      id                        = "everything"
      delete_marker_replication = true
      replica_modifications     = true
      prefix                    = null
      tags                      = null
      replication_time          = null
      event_threshold           = null
      storage_class             = null
    }
  ]
  nullable = false
}

variable "tags_iam_role_a_to_b" {
  description = "A map of tags to apply to the IAM role used for A-to-B replication."
  type        = map(string)
  nullable    = true
  default     = null
}

variable "tags_iam_role_b_to_a" {
  description = "A map of tags to apply to the IAM role used for B-to-A replication."
  type        = map(string)
  nullable    = true
  default     = null
}
