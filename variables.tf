variable "entra_id_role" {
    description = "The Entra ID role to modify the assignment policy for"
    type        = string
}

variable "assignment_rules" {
    description = "list of assignment rules to apply to the role"
    type        = list(any)
}