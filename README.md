# terraform-google-relayorb

Deploy RelayOrb (gateway + registry + worker + metrics scraper) on GCP Cloud Run.

## Module source

```hcl
module "relayorb" {
  source  = "khalidsaidi/relayorb/google"
  version = "0.1.0"

  project_id     = "your-gcp-project"
  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.0"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.0"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.0"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.0"
}
```

## Security defaults

- Secure-by-default gateway posture (`AUTH_MODE=oidc` unless explicitly switched for demo mode).
- Registry/worker are private at Cloud Run IAM (scoped `roles/run.invoker`).
- Internal calls use service-account identity tokens.
- Metrics remain bearer-protected.

## Examples

- `examples/prod-oidc`: production-oriented OIDC deployment.
- `examples/demo-anonymous`: anonymous demo deployment with LB + Cloud Armor.

## Inputs/Outputs

See `variables.tf` and `outputs.tf`.

## Related project

RelayOrb core repo:

- https://github.com/khalidsaidi/relayorb
