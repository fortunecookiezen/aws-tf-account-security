output "ebs_encryption_by_default" {
  value       = var.enable_ebs_encryption_by_default
  description = "whether this module enables ebs encryption by default in this region"
}
output "kms_key_arn" {
  value       = try(aws_kms_key.security[0].arn, null)
  description = "arn of the security kms key, null when create_guardduty_export is false"
}
output "kms_key_alias" {
  value       = try(aws_kms_alias.security_key[0].name, null)
  description = "alias of the security kms key, null when create_guardduty_export is false"
}
output "guardduty_findings_bucket_name" {
  value       = try(aws_s3_bucket.guardduty[0].id, null)
  description = "name of the guardduty findings bucket, null when create_guardduty_export is false"
}
output "guardduty_findings_bucket_arn" {
  value       = try(aws_s3_bucket.guardduty[0].arn, null)
  description = "arn of the guardduty findings bucket, null when create_guardduty_export is false"
}
output "access_analyzer_arn" {
  value       = try(aws_accessanalyzer_analyzer.analyzer[0].arn, null)
  description = "arn of the access analyzer, null when not created"
}
output "unused_access_analyzer_arn" {
  value       = try(aws_accessanalyzer_analyzer.unused_access[0].arn, null)
  description = "arn of the unused access analyzer, null when not created"
}
