# ============================================================
# 01. RESOURCE GROUP
# ============================================================

output "resource_group_name" {
  description = "Name of the enterprise hybrid connectivity resource group."
  value       = module.resource_group.name
}

output "resource_group_id" {
  description = "Resource ID of the resource group."
  value       = module.resource_group.id
}


# ============================================================
# 02. HUB AND SPOKE VIRTUAL NETWORKS
# ============================================================

output "hub_vnet_id" {
  description = "Resource ID of the Hub Virtual Network."
  value       = module.hub_network.id
}

output "hub_vnet_name" {
  description = "Name of the Hub Virtual Network."
  value       = module.hub_network.name
}

output "hub_address_space" {
  description = "Address space of the Hub Virtual Network."
  value       = var.hub_address_space
}

output "spoke_vnet_id" {
  description = "Resource ID of the Spoke Virtual Network."
  value       = module.spoke_network.id
}

output "spoke_vnet_name" {
  description = "Name of the Spoke Virtual Network."
  value       = module.spoke_network.name
}

output "spoke_address_space" {
  description = "Address space of the Spoke Virtual Network."
  value       = var.spoke_address_space
}

output "hub_subnet_ids" {
  description = "Map of Hub subnet names and resource IDs."
  value       = module.hub_subnets.subnet_ids
}

output "spoke_subnet_ids" {
  description = "Map of Spoke subnet names and resource IDs."
  value       = module.spoke_subnets.subnet_ids
}


# ============================================================
# 03. EXPRESSROUTE CIRCUIT
# ============================================================

output "expressroute_circuit_id" {
  description = "Resource ID of the ExpressRoute circuit."
  value       = module.expressroute_circuit.id
}

output "expressroute_circuit_name" {
  description = "Name of the ExpressRoute circuit."
  value       = module.expressroute_circuit.name
}

output "expressroute_service_key" {
  description = "Service key required by the ExpressRoute connectivity provider."
  value       = module.expressroute_circuit.service_key
  sensitive   = true
}

output "expressroute_provider_provisioning_state" {
  description = "Service provider provisioning state of the ExpressRoute circuit."
  value       = module.expressroute_circuit.service_provider_provisioning_state
}


# ============================================================
# 04. EXPRESSROUTE PRIVATE PEERING
# ============================================================

output "expressroute_private_peering_id" {
  description = "Resource ID of the ExpressRoute private peering."
  value       = module.expressroute_peering.id
}

output "expressroute_bgp_configuration" {
  description = "ExpressRoute private peering BGP configuration."

  value = {
    customer_asn          = var.onprem_bgp_asn
    microsoft_asn         = 12076
    primary_peer_prefix   = var.expressroute_primary_peer_prefix
    secondary_peer_prefix = var.expressroute_secondary_peer_prefix
    vlan_id               = var.expressroute_vlan_id
  }
}


# ============================================================
# 05. EXPRESSROUTE GATEWAY AND CONNECTION
# ============================================================

output "expressroute_gateway_id" {
  description = "Resource ID of the ExpressRoute Gateway."
  value       = module.expressroute_gateway.id
}

output "expressroute_gateway_name" {
  description = "Name of the ExpressRoute Gateway."
  value       = module.expressroute_gateway.name
}

output "expressroute_gateway_public_ip" {
  description = "Public IP address assigned to the ExpressRoute Gateway."
  value       = module.expressroute_public_ip.ip_address
}

output "expressroute_connection_id" {
  description = "Resource ID of the ExpressRoute connection."
  value       = module.expressroute_connection.id
}

output "expressroute_connection_name" {
  description = "Name of the ExpressRoute connection."
  value       = module.expressroute_connection.name
}


# ============================================================
# 06. ACTIVE-ACTIVE VPN GATEWAY
# ============================================================

output "vpn_gateway_id" {
  description = "Resource ID of the active-active VPN Gateway."
  value       = module.vpn_gateway.id
}

output "vpn_gateway_name" {
  description = "Name of the active-active VPN Gateway."
  value       = module.vpn_gateway.name
}

output "vpn_gateway_public_ips" {
  description = "Public IP addresses of both Azure VPN Gateway instances."

  value = {
    instance_01 = module.vpn_public_ip_1.ip_address
    instance_02 = module.vpn_public_ip_2.ip_address
  }
}

output "vpn_gateway_bgp_settings" {
  description = "Azure VPN Gateway BGP settings, including assigned BGP peer addresses."
  value       = module.vpn_gateway.bgp_settings
}


# ============================================================
# 07. LOCAL NETWORK GATEWAYS
# ============================================================

output "hq_local_network_gateway" {
  description = "HQ Local Network Gateway identification and BGP configuration."

  value = {
    id                  = module.hq_local_network_gateway.id
    name                = module.hq_local_network_gateway.name
    gateway_address     = module.hq_local_network_gateway.gateway_address
    bgp_asn             = var.onprem_bgp_asn
    bgp_peering_address = var.hq_bgp_peering_address
    address_space       = var.hq_address_space
  }
}

output "local_site_network_gateway" {
  description = "Local Site Network Gateway identification and BGP configuration."

  value = {
    id                  = module.local_local_network_gateway.id
    name                = module.local_local_network_gateway.name
    gateway_address     = module.local_local_network_gateway.gateway_address
    bgp_asn             = var.onprem_bgp_asn
    bgp_peering_address = var.local_bgp_peering_address
    address_space       = var.local_address_space
  }
}


# ============================================================
# 08. SITE-TO-SITE VPN CONNECTIONS
# ============================================================

output "vpn_connections" {
  description = "Resource IDs and names of both site-to-site VPN connections."

  value = {
    hq = {
      id   = module.hq_vpn_connection.id
      name = module.hq_vpn_connection.name
    }

    local_site = {
      id   = module.local_vpn_connection.id
      name = module.local_vpn_connection.name
    }
  }
}


# ============================================================
# 09. AZURE FIREWALL AND FIREWALL POLICY
# ============================================================

output "azure_firewall_id" {
  description = "Resource ID of Azure Firewall."
  value       = module.azure_firewall.id
}

output "azure_firewall_name" {
  description = "Name of Azure Firewall."
  value       = module.azure_firewall.name
}

output "azure_firewall_private_ip" {
  description = "Private IP address used as the next hop in user-defined routes."
  value       = module.azure_firewall.private_ip_address
}

output "azure_firewall_public_ip" {
  description = "Public IP address assigned to Azure Firewall."
  value       = module.firewall_public_ip.ip_address
}

output "firewall_policy_id" {
  description = "Resource ID of the Azure Firewall Policy."
  value       = module.firewall_policy.id
}


# ============================================================
# 10. ROUTE TABLES
# ============================================================

output "gateway_route_table_id" {
  description = "Resource ID of the GatewaySubnet route table."
  value       = module.gateway_route_table.id
}

output "firewall_route_table_id" {
  description = "Resource ID of the AzureFirewallSubnet route table."
  value       = module.firewall_route_table.id
}

output "spoke_workload_route_table_ids" {
  description = "Map of Spoke workload subnets and associated route table IDs."

  value = {
    for subnet, route_table in module.spoke_workload_route_tables :
    subnet => route_table.id
  }
}


# ============================================================
# 11. NETWORK SECURITY GROUPS
# ============================================================

output "network_security_group_ids" {
  description = "Resource IDs of the six subnet-level Network Security Groups."

  value = {
    web              = module.web_nsg.id
    application      = module.application_nsg.id
    database         = module.database_nsg.id
    management       = module.management_nsg.id
    shared_services  = module.shared_services_nsg.id
    private_endpoint = module.private_endpoint_nsg.id
  }
}


# ============================================================
# 12. WINDOWS VIRTUAL MACHINE
# ============================================================

output "virtual_machine_id" {
  description = "Resource ID of the Windows Server virtual machine."
  value       = module.virtual_machine.id
}

output "virtual_machine_name" {
  description = "Name of the Windows Server virtual machine."
  value       = module.virtual_machine.name
}

output "virtual_machine_private_ip" {
  description = "Private IP address of the Windows Server virtual machine."
  value       = module.virtual_machine.private_ip_address
}

output "virtual_machine_nic_id" {
  description = "Resource ID of the virtual machine network interface."
  value       = module.virtual_machine.network_interface_id
}

output "virtual_machine_managed_identity_principal_id" {
  description = "Principal ID of the VM system-assigned Managed Identity."
  value       = module.virtual_machine.principal_id
}


# ============================================================
# 13. AZURE BASTION
# ============================================================

output "bastion_id" {
  description = "Resource ID of Azure Bastion."
  value       = module.bastion.id
}

output "bastion_name" {
  description = "Name of Azure Bastion."
  value       = module.bastion.name
}

output "bastion_public_ip" {
  description = "Public IP address assigned to Azure Bastion."
  value       = module.bastion_public_ip.ip_address
}

output "bastion_dns_name" {
  description = "DNS name assigned to Azure Bastion."
  value       = module.bastion.dns_name
}


# ============================================================
# 14. AZURE KEY VAULT
# ============================================================

output "key_vault_id" {
  description = "Resource ID of Azure Key Vault."
  value       = module.key_vault.id
}

output "key_vault_name" {
  description = "Globally unique name of Azure Key Vault."
  value       = module.key_vault.name
}

output "key_vault_uri" {
  description = "URI used by authorised applications to access Azure Key Vault."
  value       = module.key_vault.vault_uri
}


# ============================================================
# 15. PRIVATE ENDPOINT AND PRIVATE DNS
# ============================================================

output "key_vault_private_endpoint_id" {
  description = "Resource ID of the Key Vault Private Endpoint."
  value       = azurerm_private_endpoint.key_vault.id
}

output "key_vault_private_endpoint_ip" {
  description = "Private IP address assigned to the Key Vault Private Endpoint."
  value       = azurerm_private_endpoint.key_vault.private_service_connection[0].private_ip_address
}

output "key_vault_private_dns_zone" {
  description = "Private DNS zone used for Key Vault name resolution."
  value       = azurerm_private_dns_zone.key_vault.name
}

output "vm_key_vault_role_assignment_id" {
  description = "Resource ID of the Key Vault Secrets User role assignment."
  value       = azurerm_role_assignment.vm_key_vault_access.id
}


# ============================================================
# 16. LOG ANALYTICS WORKSPACE
# ============================================================

output "log_analytics_workspace_resource_id" {
  description = "Azure resource ID of the central Log Analytics workspace."
  value       = module.log_analytics.id
}

output "log_analytics_workspace_name" {
  description = "Name of the central Log Analytics workspace."
  value       = module.log_analytics.name
}

output "log_analytics_workspace_id" {
  description = "Unique workspace ID used to identify the Log Analytics workspace."
  value       = module.log_analytics.workspace_id
}


# ============================================================
# 17. DIAGNOSTIC SETTINGS
# ============================================================

output "diagnostic_setting_ids" {
  description = "Resource IDs of the centralised diagnostic settings."

  value = {
    for resource, diagnostic in module.diagnostic_settings :
    resource => diagnostic.id
  }
}