# Fetch TLS cert from Bitbucket to compute SHA1 thumbprint (avoid hardcoding)
data "tls_certificate" "bitbucket" {
  url = "https://api.bitbucket.org/2.0/workspaces/${var.workspace}/pipelines-config/identity/oidc"
}

resource "aws_iam_openid_connect_provider" "bitbucket_oidc" {
  url = "https://api.bitbucket.org/2.0/workspaces/${var.workspace}/pipelines-config/identity/oidc"

  client_id_list = [
    "ari:cloud:bitbucket::workspace/${var.workspace}"
  ]

  thumbprint_list = [
    replace(lower(data.tls_certificate.bitbucket.certificates[0].sha1_fingerprint), ":", "")
  ]
}

locals {
  repo_trust_statements = [
    for repo in var.bitbucket_repos : {
      Effect = "Allow"
      Principal = {
        Federated = aws_iam_openid_connect_provider.bitbucket_oidc.arn
      }
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "api.bitbucket.org/2.0/workspaces/${var.workspace}/pipelines-config/identity/oidc:aud" = "ari:cloud:bitbucket::workspace/${var.workspace}"
        }
        StringLike = {
          "api.bitbucket.org/2.0/workspaces/${var.workspace}/pipelines-config/identity/oidc:sub" = "repo:${var.workspace}/${repo}:ref:refs/heads/*"
        }
      }
    }
  ]

  trust_statements = local.repo_trust_statements
}

resource "aws_iam_role" "bitbucket_oidc_role1" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = local.trust_statements
  })

  tags = var.tags
}


resource "aws_iam_role_policy_attachment" "attach_policy_name" {
  count = length(trimspace(var.policy_name)) > 0 ? 1 : 0
  role  = aws_iam_role.bitbucket_oidc_role1.name
  policy_arn = "arn:aws:iam::aws:policy/${var.policy_name}"
}

resource "aws_iam_role_policy_attachment" "attach_managed_list" {
  count      = length(var.managed_policy_arns)
  role       = aws_iam_role.bitbucket_oidc_role1.name
  policy_arn = var.managed_policy_arns[count.index]
}

# Attach the provided inline policy (your custom policy) — created only when attach_inline_policy = true
resource "aws_iam_role_policy" "inline_policy" {
  count = var.attach_inline_policy ? 1 : 0
  name  = "${var.role_name}-inline-policy"
  role  = aws_iam_role.bitbucket_oidc_role1.id
  policy = jsonencode(var.inline_policy_document)
}
