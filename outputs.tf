output "devops_project_id" {
  description = "OCID of the DevOps project"
  value       = oci_devops_project.devops_project.id
}

output "devops_project_name" {
  description = "Name of the DevOps project"
  value       = oci_devops_project.devops_project.name
}

output "notification_topic_id" {
  description = "OCID of the notification topic"
  value       = oci_ons_notification_topic.devops_notification_topic.id
}

output "notification_subscription_id" {
  description = "OCID of the notification subscription"
  value       = oci_ons_subscription.devops_email_subscription.id
}

output "log_group_id" {
  description = "OCID of the log group"
  value       = oci_logging_log_group.devops_log_group.id
}

output "log_group_name" {
  description = "Name of the log group"
  value       = oci_logging_log_group.devops_log_group.display_name
}

