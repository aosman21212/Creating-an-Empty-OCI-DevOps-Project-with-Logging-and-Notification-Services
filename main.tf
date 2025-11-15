terraform {
  required_version = ">= 1.0"
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 5.0"
    }
  }
}

# Configure the OCI Provider
provider "oci" {
  tenancy_ocid     = var.tenancy_ocid
  user_ocid        = var.user_ocid
  fingerprint      = var.fingerprint
  private_key_path = var.private_key_path
  region           = var.region
}

# OCI DevOps Project
resource "oci_devops_project" "devops_project" {
  compartment_id = var.compartment_id
  name           = var.project_name
  description    = var.project_description

  notification_config {
    topic_id = oci_ons_notification_topic.devops_notification_topic.id
  }

  freeform_tags = {
    "Project" = "DevOps"
    "ManagedBy" = "Terraform"
  }
}

# Notification Topic
resource "oci_ons_notification_topic" "devops_notification_topic" {
  compartment_id = var.compartment_id
  name           = var.notification_topic_name
  description    = "Notification topic for ${var.project_name} DevOps project"
}

# Notification Subscription (Email)
resource "oci_ons_subscription" "devops_email_subscription" {
  compartment_id = var.compartment_id
  topic_id       = oci_ons_notification_topic.devops_notification_topic.id
  protocol       = "EMAIL"
  endpoint       = var.subscription_email
}

# Log Group
resource "oci_logging_log_group" "devops_log_group" {
  compartment_id = var.compartment_id
  display_name   = var.log_group_name
  description    = "Log group for ${var.project_name} DevOps project"
}

# Optional: DevOps Service Log (if enabled)
resource "oci_logging_log" "devops_service_log" {
  count = var.enable_devops_service_logs ? 1 : 0

  display_name       = "${var.project_name}-service-log"
  log_group_id       = oci_logging_log_group.devops_log_group.id
  log_type           = "SERVICE"
  is_enabled         = true
  retention_duration = 30

  configuration {
    source {
      category    = "all"
      resource    = oci_devops_project.devops_project.id
      service     = "devops"
      source_type = "OCISERVICE"
    }
  }
}

