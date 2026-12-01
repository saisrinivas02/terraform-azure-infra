#!/usr/bin/env bash
# One-time setup: storage account that holds Terraform remote state.
set -euo pipefail

LOCATION="${LOCATION:-centralindia}"
RG="${RG:-rg-tfstate}"
SA="${SA:-sttfstate$RANDOM}"
CONTAINER="tfstate"

az group create --name "$RG" --location "$LOCATION" --output none
az storage account create --name "$SA" --resource-group "$RG" --location "$LOCATION" \
  --sku Standard_LRS --min-tls-version TLS1_2 --allow-blob-public-access false \
  --output none
az storage account blob-service-properties update --account-name "$SA" \
  --resource-group "$RG" --enable-versioning true --output none
az storage container create --name "$CONTAINER" --account-name "$SA" \
  --auth-mode login --output none

echo "Backend ready. Put this in envs/<env>/backend.hcl:"
echo "resource_group_name  = \"$RG\""
echo "storage_account_name = \"$SA\""
echo "container_name       = \"$CONTAINER\""
echo "use_azuread_auth     = true"
