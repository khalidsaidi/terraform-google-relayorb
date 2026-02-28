variable "project_id" {
  type        = string
  description = "GCP project ID"
}

variable "region" {
  type        = string
  description = "GCP region"
  default     = "us-central1"
}

variable "env" {
  type        = string
  description = "Deployment environment label"
  default     = "prod"
}

variable "release_version" {
  type        = string
  description = "Version label injected into services"
  default     = "v0.1.0"
}

variable "gateway_service_name" {
  type    = string
  default = "relayorb-gateway-prod"
}

variable "registry_service_name" {
  type    = string
  default = "relayorb-registry-prod"
}

variable "worker_service_name" {
  type    = string
  default = "relayorb-rag-prod"
}

variable "scraper_service_name" {
  type    = string
  default = "relayorb-metrics-scraper-prod"
}

variable "gateway_service_account_id" {
  type    = string
  default = "relayorb-gateway-sa"
}

variable "registry_service_account_id" {
  type    = string
  default = "relayorb-registry-sa"
}

variable "worker_service_account_id" {
  type    = string
  default = "relayorb-rag-sa"
}

variable "scraper_service_account_id" {
  type    = string
  default = "relayorb-otel-scraper-sa"
}

variable "gateway_image" {
  type        = string
  description = "Gateway container image"
}

variable "registry_image" {
  type        = string
  description = "Registry container image"
}

variable "worker_image" {
  type        = string
  description = "Worker container image"
}

variable "scraper_image" {
  type        = string
  description = "Metrics scraper container image"
}

variable "gateway_database_url" {
  type        = string
  description = "Gateway DATABASE_URL"
  default     = "sqlite:///tmp/relayorb-gateway.db?mode=rwc"
}

variable "registry_database_url" {
  type        = string
  description = "Registry DATABASE_URL"
  default     = "sqlite:///tmp/relayorb-registry.db?mode=rwc"
}

variable "gateway_auth_mode" {
  type        = string
  description = "Gateway AUTH_MODE for non-demo deployments"
  default     = "oidc"
}

variable "gateway_policy_path" {
  type        = string
  description = "Gateway policy file path"
  default     = "config/policy.toml"
}

variable "gateway_metrics_secret_name" {
  type    = string
  default = "relayorb-prod-gateway-metrics-token"
}

variable "registry_metrics_secret_name" {
  type    = string
  default = "relayorb-prod-registry-metrics-token"
}

variable "worker_metrics_secret_name" {
  type    = string
  default = "relayorb-prod-worker-metrics-token"
}

variable "anonymous_demo_mode" {
  type        = bool
  description = "Enable anonymous public demo mode on the gateway"
  default     = false
}

variable "demo_allowed_capabilities" {
  type        = list(string)
  description = "Allowlisted demo capabilities"
  default     = ["rag.search@v1", "demo.echo@v1"]
}

variable "demo_max_request_bytes" {
  type    = number
  default = 32768
}

variable "demo_rate_limit_per_minute" {
  type    = number
  default = 30
}

variable "demo_rate_limit_burst" {
  type    = number
  default = 10
}

variable "demo_cache_ttl_seconds" {
  type    = number
  default = 45
}

variable "enable_external_lb" {
  type        = bool
  description = "Expose gateway through external HTTPS LB + Cloud Armor"
  default     = false
}

variable "gateway_ingress" {
  type        = string
  description = "Gateway ingress when external LB is disabled"
  default     = "INGRESS_TRAFFIC_ALL"
}

variable "demo_domain_name" {
  type        = string
  description = "Optional custom domain for demo HTTPS"
  default     = ""
}

variable "cloud_armor_rate_limit_per_minute" {
  type    = number
  default = 60
}

variable "gateway_max_instances" {
  type    = number
  default = 5
}

variable "gateway_concurrency" {
  type    = number
  default = 20
}

variable "gateway_timeout_seconds" {
  type    = number
  default = 10
}

variable "gateway_cpu" {
  type    = number
  default = 1
}

variable "gateway_memory" {
  type    = string
  default = "512Mi"
}

variable "registry_max_instances" {
  type    = number
  default = 3
}

variable "registry_concurrency" {
  type    = number
  default = 20
}

variable "registry_timeout_seconds" {
  type    = number
  default = 10
}

variable "registry_cpu" {
  type    = number
  default = 1
}

variable "registry_memory" {
  type    = string
  default = "512Mi"
}

variable "worker_max_instances" {
  type    = number
  default = 3
}

variable "worker_concurrency" {
  type    = number
  default = 10
}

variable "worker_timeout_seconds" {
  type    = number
  default = 10
}

variable "worker_cpu" {
  type    = number
  default = 1
}

variable "worker_memory" {
  type    = string
  default = "512Mi"
}

variable "scraper_max_instances" {
  type    = number
  default = 1
}

variable "scraper_concurrency" {
  type    = number
  default = 1
}

variable "scraper_timeout_seconds" {
  type    = number
  default = 30
}

variable "scraper_cpu" {
  type    = number
  default = 1
}

variable "scraper_memory" {
  type    = string
  default = "512Mi"
}
