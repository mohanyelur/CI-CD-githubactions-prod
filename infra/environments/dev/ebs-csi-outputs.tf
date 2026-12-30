output "ebs_csi_pod_identity_role_arn" {
  description = "IAM role assumed by the EBS CSI controller through EKS Pod Identity."
  value       = aws_iam_role.ebs_csi.arn
}

output "ebs_csi_addon_version" {
  description = "EKS-managed Amazon EBS CSI driver add-on version."
  value       = aws_eks_addon.ebs_csi.addon_version
}

output "pod_identity_agent_addon_version" {
  description = "EKS Pod Identity Agent add-on version."
  value       = aws_eks_addon.pod_identity_agent.addon_version
}
