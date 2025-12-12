variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "workspace" {
  description = "Bitbucket workspace slug (used to build OIDC URL and aud claims)"
  type        = string
}

variable "role_name" {
  description = "Name of the IAM role to create"
  type        = string
  default     = "bitbucket-oidc-role"
}

variable "aws_account_id" {
  description = "AWS account ID (used for optional root assume-role principal)"
  type        = string
}

variable "bitbucket_repos" {
  description = "List of Bitbucket repo slugs (within the workspace) allowed to assume the role. Example: [\"repo-a\",\"repo-b\"]"
  type        = list(string)
  default     = []
}

variable "policy_name" {
  description = "Name of AWS managed policy to attach (e.g. 'AmazonS3ReadOnlyAccess'). If empty, use managed_policy_arns instead."
  type        = string
  default     = ""
}

variable "managed_policy_arns" {
  description = "List of full managed policy ARNs to attach (optional). Example: [\"arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess\"]"
  type        = list(string)
  default     = []
}

variable "attach_inline_policy" {
  description = "Whether to attach an inline policy (true/false)"
  type        = bool
  default     = false
}

variable "inline_policy_document" {
  description = "A JSON policy document (map) used when attach_inline_policy = true"
  type        = any
  default     = {}
}

variable "tags" {
  description = "Tags to attach to created resources"
  type        = map(string)
  default     = {}
}

