variable "workspace" {
  description = "Bitbucket workspace id (slug). Example: myteam"
  type        = string
}

variable "role_name" {
  description = "IAM role name to create"
  type        = string
  default     = "bitbucket-pipelines-oidc-role"
}

variable "aws_account_id" {
  description = "AWS account ID (used to allow account root assume role)"
  type        = string
}

variable "bitbucket_repos" {
  description = "List of Bitbucket repo slugs in the workspace to allow. Example: [\"repo-a\",\"repo-b\"]"
  type        = list(string)
  default     = []
}

variable "policy_name" {
  description = "Name of AWS managed policy to attach (e.g. 'AmazonS3ReadOnlyAccess'). If empty, no policy is attached via this variable."
  type        = string
  default     = ""
}

variable "managed_policy_arns" {
  description = "List of full managed policy ARNs to attach (optional)"
  type        = list(string)
  default     = []
}

variable "attach_inline_policy" {
  description = "Whether to attach an inline policy (true/false)"
  type        = bool
  default     = false
}

variable "inline_policy_document" {
  description = "A JSON policy document used when attach_inline_policy = true"
  type        = any
  default     = {}
}

variable "tags" {
  description = "Tags to attach to created resources"
  type        = map(string)
  default     = {}
}

