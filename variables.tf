variable "environment" {
  type    = string
  default = "developpement"
}

variable "location" {
  type    = string
  default = "francecentral"
}

variable "app_name" {
  type    = string
  default = "ao-watcher"
}

variable "github_token" {
  type      = string
  sensitive = true
}

variable "email_expediteur" {
  type    = string
  default = ""
}

variable "email_password" {
  type    = string
  default = ""
}

variable "email_destinataires" {
  type    = string
  default = ""
}

variable "smtp_server" {
  type    = string
  default = ""
}

variable "smtp_port" {
  type    = string
  default = ""
}

variable "gemini_api_key" {
  type    = string
  default = ""
}





