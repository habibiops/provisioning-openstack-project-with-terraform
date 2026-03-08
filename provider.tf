terraform {
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = ">= 3.4.0"
    }
  }
}

provider "openstack" {
  tenant_name      = "<project-name>"
  auth_url         = "<auth-url>"
  region           = "<region>"
  application_credential_id     = "<application-credential-id>"
  application_credential_secret = "<application-credential-secret>"
  insecure = true
}

