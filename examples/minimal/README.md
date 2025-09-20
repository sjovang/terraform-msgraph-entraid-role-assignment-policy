<!-- BEGIN_TF_DOCS -->
# Minimal example

Minimal example that will configure the max time a user can be eligible for the `Global Administrator` role to be 4 hours

```hcl
terraform {
    required_providers {
      msgraph = {
        source  = "microsoft/msgraph"
        version = "~> 0.2"
      }
    }
}

provider "msgraph" {}

module "role_assignment_policy" {
    source = "../../"

    entra_id_role = "Global Administrator"
    assignment_rules = [
        {
          "@odata.type" = "#microsoft.graph.unifiedRoleManagementPolicyExpirationRule"
          id = "Expiration_EndUser_Assignment"
          maximumDuration = "PT4H"
        }
    ]
}
```

<!-- markdownlint-disable MD033 -->
## Requirements

The following requirements are needed by this module:

- <a name="requirement_msgraph"></a> [msgraph](#requirement\_msgraph) (~> 0.2)
<!-- END_TF_DOCS -->