# terraform-msgraph-entraid-role-assignment-policy

Create a role assignment policy for an Entra ID role in Privileged Identity Management

> [!IMPORTANT]
> This module is using [terraform-provider-msgraph](https://registry.terraform.io/providers/microsoft/msgraph/latest). This provider is currently in preview, and while this module has been tested and works fine, there might be breaking changes

> [!NOTE]
> More documentation on the expected format for the various types of rules you can use are described in https://learn.microsoft.com/en-us/graph/api/unifiedrolemanagementpolicyrule-update?view=graph-rest-beta&tabs=http

## Required permissions

* `RoleManagementPolicy.ReadWrite.Directory`