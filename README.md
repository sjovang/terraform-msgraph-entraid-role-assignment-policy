<!-- BEGIN_TF_DOCS -->
# terraform-msgraph-entraid-role-assignment-policy

Create a role assignment policy for an Entra ID role in Privileged Identity Management

> [!IMPORTANT]
> This module is using [terraform-provider-msgraph](https://registry.terraform.io/providers/microsoft/msgraph/latest). This provider is currently in preview, and while this module has been tested and works fine, there might be breaking changes

> [!NOTE]
> More documentation on the expected format for the various types of rules you can use are described in https://learn.microsoft.com/en-us/graph/api/unifiedrolemanagementpolicyrule-update?view=graph-rest-beta&tabs=http

## Required permissions

* `RoleManagementPolicy.ReadWrite.Directory`

<!-- markdownlint-disable MD033 -->
## Requirements

The following requirements are needed by this module:

- <a name="requirement_msgraph"></a> [msgraph](#requirement\_msgraph) (~> 0.2)

## Resources

The following resources are used by this module:

- [msgraph_resource.policy_rules](https://registry.terraform.io/providers/microsoft/msgraph/latest/docs/resources/resource) (resource)
- [msgraph_resource.role](https://registry.terraform.io/providers/microsoft/msgraph/latest/docs/data-sources/resource) (data source)
- [msgraph_resource.role_assignment_policy](https://registry.terraform.io/providers/microsoft/msgraph/latest/docs/data-sources/resource) (data source)

<!-- markdownlint-disable MD013 -->
## Required Inputs

The following input variables are required:

### <a name="input_assignment_rules"></a> [assignment\_rules](#input\_assignment\_rules)

Description: list of assignment rules to apply to the role

Type: `list(any)`

### <a name="input_entra_id_role"></a> [entra\_id\_role](#input\_entra\_id\_role)

Description: The Entra ID role to modify the assignment policy for

Type: `string`

## Optional Inputs

No optional inputs.

## Outputs

No outputs.

## Modules

No modules.
<!-- END_TF_DOCS -->