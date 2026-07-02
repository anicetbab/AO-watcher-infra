# terraform {
#   backend "azurerm" {
#     resource_group_name  = "TERRAFORM_STATES"
#     storage_account_name = "inventivtfstates"
#     container_name       = "terraformstates"
#     key                  = "ao-watcher/developpement/terraform.tfstate"
#   }
# }

terraform {
  backend "azurerm" {}   # vide → config injectée par GitHub Actions
}
