output "gateway_service_url" {
  value = google_cloud_run_v2_service.gateway.uri
}

output "registry_service_url" {
  value = google_cloud_run_v2_service.registry.uri
}

output "worker_service_url" {
  value = google_cloud_run_v2_service.worker.uri
}

output "scraper_service_url" {
  value = google_cloud_run_v2_service.scraper.uri
}

output "gateway_service_account" {
  value = google_service_account.gateway.email
}

output "registry_service_account" {
  value = google_service_account.registry.email
}

output "worker_service_account" {
  value = google_service_account.worker.email
}

output "scraper_service_account" {
  value = google_service_account.scraper.email
}

output "lb_ip" {
  value = var.enable_external_lb ? google_compute_global_address.demo[0].address : null
}

output "lb_http_url" {
  value = var.enable_external_lb ? "http://${google_compute_global_address.demo[0].address}" : null
}

output "lb_https_url" {
  value = var.enable_external_lb && var.demo_domain_name != "" ? "https://${var.demo_domain_name}" : null
}
