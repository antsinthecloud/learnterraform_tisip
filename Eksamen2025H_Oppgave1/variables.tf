variable "location" {
  type = string
}

variable "env" {
  type    = string
  default = "dev"
}

variable "storage_account_replication" {
  type    = string
  default = "LRS"
}

variable "tags" {
  type = map(string)
}
variable "subscription_id" {
  type        = string
  description = "Azure subscription to deploy into"
  default     = "7a3c6854-0fe1-42eb-b5b9-800af1e53d70"
}
