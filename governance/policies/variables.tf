variable "management_group_name" {
  description = "Management group name"
  type        = string
  default     = "mg-rpr-online"
}

variable "dev_sub_id" {
  type = string
  default = "0000000000000000"
}

variable "enforce_policies" {
  type    = bool
  default = false
}

variable "allowed_locations" {
  type    = list(string)
  default = ["uksouth", "ukwest"]
}