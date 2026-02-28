terraform {
  required_version = ">= 1.6.0"
}

provider "google" {
  project = "relayorb-demo"
  region  = "us-central1"
}

module "relayorb" {
  source = "../.."

  project_id = "relayorb-demo"
  env        = "demo"

  gateway_service_name  = "relayorb-gateway-demo"
  registry_service_name = "relayorb-registry-demo"
  worker_service_name   = "relayorb-rag-demo"
  scraper_service_name  = "relayorb-metrics-scraper-demo"

  anonymous_demo_mode = true
  enable_external_lb  = true
  demo_domain_name    = ""

  demo_allowed_capabilities = ["rag.search@v1", "demo.echo@v1"]

  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.0"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.0"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.0"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.0"
}
