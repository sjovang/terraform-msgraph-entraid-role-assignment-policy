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