# OCI DevOps Project with Logging and Notifications

This Terraform configuration creates an empty OCI DevOps project with integrated logging and notification services.

## Resources Created

- **OCI DevOps Project**: An empty DevOps project ready for CI/CD pipelines
- **Notification Topic**: ONS topic for project notifications
- **Email Subscription**: Email subscription to receive notifications
- **Log Group**: Logging group for DevOps project logs
- **Service Log** (optional): DevOps service log if enabled

## Prerequisites

1. OCI CLI or Terraform installed
2. OCI API key configured
3. Required IAM policies for:
   - DevOps project creation
   - Notification service management
   - Logging service management

## Configuration

All configuration values are set in `terraform.tfvars`. Key variables include:

- `region`: OCI region (e.g., me-riyadh-1)
- `compartment_id`: OCID of the target compartment
- `project_name`: Name of the DevOps project
- `subscription_email`: Email for notifications
- `private_key_path`: Path to OCI API private key

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Review the execution plan**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

4. **Destroy resources** (when no longer needed):
   ```bash
   terraform destroy
   ```

## Important Notes

- The `terraform.tfvars` file contains sensitive information and should not be committed to version control
- Ensure the private key file exists at the specified path
- The email subscription requires confirmation via email before it becomes active
- Service logs are disabled by default (`enable_devops_service_logs = false`)

## Outputs

After successful deployment, Terraform will output:
- DevOps project OCID
- Notification topic OCID
- Notification subscription OCID
- Log group OCID and name

