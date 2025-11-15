variable "region" {
  description = "OCI region for resources"
  type        = string
}

variable "compartment_id" {
  description = "OCID of the compartment where resources will be created"
  type        = string
}

variable "project_name" {
  description = "Name of the DevOps project"
  type        = string
}

variable "project_description" {
  description = "Description of the DevOps project"
  type        = string
}

variable "notification_topic_name" {
  description = "Name of the notification topic"
  type        = string
}

variable "subscription_email" {
  description = "Email address for notification subscription"
  type        = string
}

variable "log_group_name" {
  description = "Name of the log group"
  type        = string
}

variable "enable_devops_service_logs" {
  description = "Enable DevOps service logs"
  type        = bool
  default     = false
}

variable "tenancy_ocid" {
  description = "OCID of the tenancy"
  type        = string
}

variable "user_ocid" {
  description = "OCID of the user"
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint of the API key"
  type        = string
}

variable "private_key_path" {
  description = "Path to the private key file"
  type        = string
}

