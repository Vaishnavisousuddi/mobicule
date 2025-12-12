# Replace with your real values
workspace       = "ammu-workspace"
role_name       = "bitbucket-oidc-role1"
aws_account_id  = "476120258506"

# list repo slugs (inside the workspace) you want allowed
bitbucket_repos = ["sample-repo", "another-repo"]

# don't attach any managed policies (we will use only the inline policy)
policy_name = ""
managed_policy_arns = []

# attach your custom inline policy (set to true)
attach_inline_policy = true

inline_policy_document = {
  Version = "2012-10-17"
  Statement = [
    {
      Effect = "Allow"
      Action = [
        "ecr:GetAuthorizationToken",
        "ecr:BatchCheckLayerAvailability",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:PutImage"
      ]
      Resource = "*"
    },
    {
      Effect = "Allow"
      Action = [
        "eks:DescribeCluster"
      ]
      Resource = "*"
    }
  ]
}

tags = {
  Environment = "dev"
  Owner       = "vaishnavi"
}

region = "ap-south-1"
