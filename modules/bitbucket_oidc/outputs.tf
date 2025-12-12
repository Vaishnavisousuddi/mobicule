output "role_name" {
  description = "Name of the IAM role"
  value       = aws_iam_role.bitbucket_oidc_role1.name
}

output "oidc_provider_arn" {
  value = aws_iam_openid_connect_provider.bitbucket_oidc.arn
}

output "role_arn" {
  value = aws_iam_role.bitbucket_oidc_role1.arn
}
