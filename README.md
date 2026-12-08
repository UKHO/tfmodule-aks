# Terraform Module for AKS Clusters

This Terraform module creates an Azure Kubernetes Service cluster and its user
node pools. It also configures optional Istio service mesh, Flux, private
endpoint, KMS, and managed Entra ID RBAC features.

## Required Resources

- An Azure resource group, or a resource group managed by the caller.
- AzureRM providers configured for the `azurerm.spoke` and `azurerm.hub`
  provider aliases declared by the module.
- A virtual network and an AKS node-subnet referenced by `vnet_name` and
  `aks_subnet_name`.

## Inputs

The caller must provide these required inputs:

| Input | Type | Purpose |
|---|---|---|
| `resource_group_name` | `string` | Cluster resource group name |
| `location` | `string` | Azure region |
| `tenant_id` | `string` | Microsoft Entra tenant ID |
| `aks_name` | `string` | AKS cluster name |
| `aks_sku` | `string` | AKS SKU tier |
| `aks_kubernetes_version` | `string` | Kubernetes version |
| `aks_system_node_vm_size` | `string` | System node VM size |
| `aks_system_node_disk_size` | `number` | System node OS disk size in GB |
| `aks_system_node_min_count` | `number` | Minimum system node count |
| `aks_system_node_max_count` | `number` | Maximum system node count |
| `user_node_pools` | `list(object(...))` | User node pool definitions |
| `vnet_name` | `string` | Virtual network name |
| `aks_subnet_name` | `string` | AKS node-subnet name |

Optional inputs include private endpoint configuration (`pe_enabled`,
default `true`), Istio (`istio_enabled`, default `false`), Flux configuration
(`flux_enabled`, default `false`, and `apply_flux_configuration`, default
`true`), KMS, web application routing, autoscaling profile settings, tags, and
IP rules. Refer to `variables.tf` for the complete input list and defaults.

## Usage

The following example supplies module inputs and builds the caller-owned
`user_node_pools` value. Variables with names prefixed by `var.` are inputs to
the caller's root Terraform configuration; they are not module inputs unless
they appear in the `module "aks"` block.

```terraform
locals {
  user_node_pools = [
    {
      name      = "linuxpool"
      os_type   = "Linux"
      vm_size   = var.aks_linux_node_vm_size
      disk_size = var.aks_linux_node_disk_size
      min_count = var.aks_linux_node_min_count
      max_count = var.aks_linux_node_max_count
    }
  ]
}

module "aks" {
  source = "github.com/UKHO/tfmodule-aks"

  providers = {
    azurerm       = azurerm.spoke
    azurerm.spoke = azurerm.spoke
    azurerm.hub   = azurerm.hub
  }

  resource_group_name       = azurerm_resource_group.this.name
  location                  = var.location
  tenant_id                 = var.tenant_id
  aks_name                  = var.aks_name
  aks_sku                   = var.aks_sku
  aks_kubernetes_version    = var.aks_kubernetes_version
  aks_system_node_vm_size   = var.aks_system_node_vm_size
  aks_system_node_disk_size = var.aks_system_node_disk_size
  aks_system_node_min_count = var.aks_system_node_min_count
  aks_system_node_max_count = var.aks_system_node_max_count
  vnet_name                 = var.vnet_name
  aks_subnet_name           = var.aks_subnet_name
  user_node_pools           = local.user_node_pools

  tags     = var.tags
  ip_rules = var.ip_rules

  flux_enabled                = var.flux_enabled
  apply_flux_configuration    = var.apply_flux_configuration
  flux_git_repository_url     = var.flux_git_repository_url
  flux_git_reference_type     = var.flux_git_reference_type
  flux_git_reference_value    = var.flux_git_reference_value
  flux_ssh_private_key_base64 = var.flux_ssh_private_key_base64
  flux_git_repository_path    = var.flux_git_repository_path

  pe_enabled = var.pe_enabled
}
```

The module validates required values and rejects invalid node pool fields.
When `apply_flux_configuration` is `true`, the module validates the Flux Git
repository URL, reference, SSH key, and path even if `flux_enabled` is `false`.
To disable Flux without supplying these values, set both `flux_enabled` and
`apply_flux_configuration` to `false`.

## Outputs

The module exposes cluster and identity values, including:

- `kubernetes_cluster_id`
- `oidc_issuer_url`
- `node_resource_group_id`
- `identity_principal_id`
- `secret_identity_principal_id`
- `secret_identity_client_id`
- `kubelet_identity_principal_id`
- `webapprouting_identity_client_id`
- `webapprouting_identity_principal_id`
