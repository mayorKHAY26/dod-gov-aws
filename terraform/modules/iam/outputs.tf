output "developer_role_arn" {
  value = aws_iam_role.developer.arn
}

output "cicd_role_arn" {
  value = aws_iam_role.cicd.arn
}

output "permission_boundary_arn" {
  value = aws_iam_policy.permission_boundary.arn
}