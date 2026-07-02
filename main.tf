resource "azurerm_resource_group" "rg" {
  name     = "rg-${var.app_name}-${var.environment}"
  location = var.location
}

resource "azurerm_service_plan" "plan" {
  name                = "plan-${var.app_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = "P1v3"
}

resource "azurerm_linux_web_app" "webapp" {
  name                = "${var.app_name}-${var.environment}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    application_stack {
      docker_image_name        = "anicetbab/ao-watcher:0.0.1"
      docker_registry_url      = "https://ghcr.io"
      docker_registry_username = "anicetbab"
      docker_registry_password = var.github_token
    }
  }

  app_settings = {
    # ── Gemini ──────────────────────────────────────────
    "GEMINI_API_KEY" = var.gemini_api_key

    # ── Email (Gmail avec mot de passe d'application) ───
    "EMAIL_EXPEDITEUR"    = var.email_expediteur
    "EMAIL_PASSWORD"      = var.email_password
    "EMAIL_DESTINATAIRES" = var.email_destinataires
    "SMTP_SERVER"         = var.smtp_server
    "SMTP_PORT"           = var.smtp_port

    # ── Paramètres de veille ─────────────────────────────
    "SCORE_MINIMUM"                   = 75
    "JOURS_RECHERCHE"                 = 7
    "INTERVALLE_VERIFICATION_MINUTES" = 60
    "BATCH_SIZE"                      = 3
    "DELAI_ENTRE_REQUETES"            = 4

    # ── PDF ──────────────────────────────────────────────
    "MAX_PAGES_PDF"        = 15
    "MAX_CHARS_PDF"        = 50000
    "SUPPRIMER_PDFS"       = true
    "CONSERVER_PDFS_JOURS" = 7

    # ── Cache ────────────────────────────────────────────
    "CACHE_DUREE_JOURS" = 3
  }

  # lifecycle {
  #   ignore_changes = [
  #     site_config[0].application_stack[0].docker_image_name   # Terraform ignore les mises à jour de l'image
  #   ]
  # }
}