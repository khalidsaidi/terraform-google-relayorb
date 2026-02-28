terraform {
  required_version = ">= 1.6.0"
}

provider "google" {
  project = "relayorb-prod"
  region  = "us-central1"
}

module "relayorb" {
  source = "../.."

  project_id = "relayorb-prod"
  env        = "prod"

  gateway_service_name  = "relayorb-gateway-prod"
  registry_service_name = "relayorb-registry-prod"
  worker_service_name   = "relayorb-rag-prod"
  scraper_service_name  = "relayorb-metrics-scraper-prod"

  gateway_auth_mode = "oidc"

  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.0"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.0"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.0"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.0"
}
