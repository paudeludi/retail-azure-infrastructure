variable "prefix" {
  description = "Management group naming prefix"
  type        = string
  default     = "mg-rpr"
}

variable "workload_subscription_ids" {
    description = "Workload related subscriptions"
    type = map(string)
    default = {}
}

