# terraform-google-relayorb

Terraform module for deploying RelayOrb in production-oriented mode on GCP Cloud Run (OIDC-first gateway posture, private registry/worker, metrics auth).

## Status

- This module repo exists and is versioned.
- Terraform Registry publish is pending (not visible on registry.terraform.io yet).
- For anonymous demo posture, use the separate module repo: `terraform-google-relayorb-demo`.

## Module source

Current (direct Git source):

```hcl
module "relayorb" {
  source = "git::https://github.com/khalidsaidi/terraform-google-relayorb.git?ref=v0.1.0"

  project_id     = "your-gcp-project"
  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.1"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.1"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.1"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.1"
}
```

Planned (after Terraform Registry publish):

```hcl
module "relayorb" {
  source  = "khalidsaidi/relayorb/google"
  version = "0.1.x"

  project_id     = "your-gcp-project"
  gateway_image  = "ghcr.io/khalidsaidi/relayorb-gateway:v0.1.1"
  registry_image = "ghcr.io/khalidsaidi/relayorb-registry:v0.1.1"
  worker_image   = "ghcr.io/khalidsaidi/relayorb-rag:v0.1.1"
  scraper_image  = "ghcr.io/khalidsaidi/relayorb-metrics-scraper:v0.1.1"
}
```

## Security defaults

- Gateway defaults to OIDC auth mode for non-demo deployments.
- Registry and worker invoker IAM is scoped to runtime service accounts.
- Internal service-to-service requests use identity tokens.
- Metrics endpoints remain bearer-protected.

## Examples

- `examples/prod-oidc`: production-oriented OIDC deployment.

## Inputs/Outputs

See `variables.tf` and `outputs.tf` for full module contract.

## Related projects

- RelayOrb core repo: https://github.com/khalidsaidi/relayorb
- Demo module repo: https://github.com/khalidsaidi/terraform-google-relayorb-demo
