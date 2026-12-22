
variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
  default     = "infra-automation"
}


variable "environments" {
  description = "Deployment environments"
  type        = set(string)
  default     = ["dev", "staging"]
}


variable "network_driver" {
  description = "Docker network driver"
  type        = string
  default     = "bridge"
}
