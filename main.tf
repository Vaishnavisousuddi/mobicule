module "bitbucket_oidc" {
  source = "./modules/bitbucket_oidc"

  workspace               = var.workspace
  role_name               = var.role_name
  aws_account_id          = var.aws_account_id
  bitbucket_repos         = var.bitbucket_repos
  policy_name             = var.policy_name
  managed_policy_arns     = var.managed_policy_arns
  attach_inline_policy    = var.attach_inline_policy
  inline_policy_document  = var.inline_policy_document
  tags                    = var.tags
}
