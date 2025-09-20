data "msgraph_resource" "role" {
    url = "roleManagement/directory/roleDefinitions"
    query_parameters = {
        "$filter" = ["displayName eq '${var.entra_id_role}'"]
    }
    response_export_values = {
        id = "value[0].id"
    }
}

data "msgraph_resource" "role_assignment_policy" {
    url         = "policies/roleManagementPolicyAssignments"
    query_parameters = {
        "$filter" = ["scopeId eq '/' and scopeType eq 'DirectoryRole' and roleDefinitionId eq '${data.msgraph_resource.role.output.id}'"]
    }
    response_export_values = {
        policy_id = "value[0].policyId"
    }
}

resource "msgraph_update_resource" "policy_rules" {
    url = "policies/roleManagementPolicies/${data.msgraph_resource.role_assignment_policy.output.policy_id}"
    body = {
        rules = var.assignment_rules
    }
}