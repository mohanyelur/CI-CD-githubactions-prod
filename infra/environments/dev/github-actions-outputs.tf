output "github_actions_ecr_push_role_arn" {
  description = "IAM role ARN to configure as the GitHub repository variable AWS_ROLE_TO_ASSUME."
  value       = aws_iam_role.github_actions_ecr_push.arn
}
