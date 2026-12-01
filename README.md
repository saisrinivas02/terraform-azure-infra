# Terraform Azure Infrastructure

![Terraform](https://github.com/saisrinivas02/terraform-azure-infra/actions/workflows/terraform.yml/badge.svg)
![Terraform](https://img.shields.io/badge/terraform-%E2%89%A51.6-7B42BC?logo=terraform)
![Azure](https://img.shields.io/badge/cloud-Azure-0078D4?logo=microsoftazure)
![Checkov](https://img.shields.io/badge/security-Checkov-4B32C3)

Reusable **Terraform modules** that provision the Azure hosting environment for
[`cicd-pipeline-azure`](https://github.com/saisrinivas02/cicd-pipeline-azure),
with separate **dev** and **prod** environments, remote state, and a CI pipeline
that formats, validates, lints and security-scans every change.

## Architecture

```mermaid
flowchart TB
    subgraph RG["Resource group: rg-statusapi-<env>"]
        subgraph VNET["VNet 10.x.0.0/16"]
            SNET["snet-app<br/>(delegated to App Service)<br/>+ NSG"]
        end
        ASP["App Service plan<br/>(B1 dev / P1v3 prod)"] --> APP["Linux Web App<br/>container from GHCR<br/>HTTPS only · TLS 1.2 · managed identity"]
        APP -. VNet integration .-> SNET
        APP --> AI["Application Insights"]
        AI --> LAW["Log Analytics workspace"]
    end
    STATE[("Azure Storage<br/>remote state + locking")]
```

## Layout

```
modules/
  network/       VNet, delegated subnet, NSG
  app_service/   Service plan + Linux Web App (container)
  monitoring/    Log Analytics + Application Insights
envs/
  dev/           small SKU, 30-day log retention, 10.10.0.0/16
  prod/          P1v3 SKU, 90-day log retention, 10.20.0.0/16
scripts/
  bootstrap-backend.sh   one-time remote-state storage setup
```

Environments are separate root modules with **separate state files**, so a mistake
in dev can never touch prod state.

## CI pipeline

| Job | Tool | Purpose |
|---|---|---|
| Validate (dev, prod) | `terraform fmt` / `validate` | formatting and syntax, run as a matrix per environment |
| TFLint | `tflint` + azurerm ruleset | catches invalid SKUs, deprecated arguments, naming issues |
| Security | Checkov | misconfiguration scan; deliberate exceptions documented in `.checkov.yaml` |
| Plan (dev) | `terraform plan` via OIDC | opt-in once Azure is connected (`AZURE_PLAN_ENABLED=true`) |

## Usage

```bash
# 1. Log in and create the remote-state storage (once)
az login
./scripts/bootstrap-backend.sh

# 2. Deploy dev
cd envs/dev
cp backend.hcl.example backend.hcl   # fill in the storage account name
terraform init -backend-config=backend.hcl
terraform plan -out=tfplan
terraform apply tfplan

# 3. Tear down when done (avoid surprise bills)
terraform destroy
```

## Design decisions

- **Modules with a small interface**: each module takes a name prefix, location, resource group and tags, so they're easy to reuse.
- **Consistent naming and tagging**: `<type>-<project>-<env>` names; `project`, `environment`, `owner`, `managed_by` tags for cost tracking.
- **Secure defaults**: HTTPS only, TLS 1.2 minimum, FTPS disabled, managed identity, public blob access disabled on the state account.
- **Security exceptions are written down**: every skipped Checkov rule has a reason in `.checkov.yaml`.
- **No secrets in the repo**: OIDC federation for CI; `backend.hcl` and state files are git-ignored.

## Roadmap

- [ ] Private endpoint for the web app in prod
- [ ] Azure Key Vault module for app secrets
- [ ] `terraform apply` job with manual approval for prod
- [ ] Infracost comment on pull requests
