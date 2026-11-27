# ============================================================
# 01. AZURE SUBSCRIPTION AND PROJECT CONFIGURATION
# ============================================================

variable "subscription_id" {
  description = "Azure subscription ID where resources will be deployed."
  type        = string
}

variable "project_name" {
  description = "Name of the enterprise hybrid connectivity project."
  type        = string
  default     = "hybrid"
}

variable "environment" {
  description = "Infrastructure deployment environment."
  type        = string
  default     = "prod"
}

variable "location" {
  description = "Azure region where resources will be deployed."
  type        = string
  default     = "uksouth"
}


# ============================================================
# 02. HUB AND SPOKE NETWORK CONFIGURATION
# ============================================================

variable "hub_address_space" {
  description = "Address space of the Hub Virtual Network."
  type        = list(string)
}

variable "spoke_address_space" {
  description = "Address space of the Spoke Virtual Network."
  type        = list(string)
}

variable "hub_subnets" {
  description = "Map of Hub VNet subnet names and address prefixes."
  type        = map(list(string))
}

variable "spoke_subnets" {
  description = "Map of Spoke VNet subnet names and address prefixes."
  type        = map(list(string))
}


# ============================================================
# 03. ON-PREMISES NETWORK CONFIGURATION
# ============================================================

variable "hq_address_space" {
  description = "On-premises HQ network address space."
  type        = list(string)
}

variable "local_address_space" {
  description = "On-premises Local Site network address space."
  type        = list(string)
}

variable "hq_public_ip" {
  description = "Public WAN IP address of the HQ FortiGate."
  type        = string
}

variable "local_public_ip" {
  description = "Public WAN IP address of the Local Site FortiGate."
  type        = string
}


# ============================================================
# 04. BGP CONFIGURATION
# ============================================================

variable "onprem_bgp_asn" {
  description = "Shared private BGP ASN used by HQ and Local Site."
  type        = number
  default     = 65010
}

variable "azure_vpn_bgp_asn" {
  description = "BGP ASN assigned to the Azure VPN Gateway."
  type        = number
  default     = 65515
}

variable "hq_bgp_peering_address" {
  description = "BGP peering loopback IP address of the HQ FortiGate."
  type        = string
  default     = "172.16.2.1"
}

variable "local_bgp_peering_address" {
  description = "BGP peering loopback IP address of the Local Site FortiGate."
  type        = string
  default     = "172.16.1.1"
}


# ============================================================
# 05. VPN GATEWAY AND CONNECTION CONFIGURATION
# ============================================================

variable "vpn_gateway_sku" {
  description = "SKU of the active-active Azure VPN Gateway."
  type        = string
  default     = "VpnGw1AZ"
}

variable "hq_vpn_shared_key" {
  description = "IPsec pre-shared key for the HQ VPN connection."
  type        = string
  sensitive   = true
}

variable "local_vpn_shared_key" {
  description = "IPsec pre-shared key for the Local Site VPN connection."
  type        = string
  sensitive   = true
}


# ============================================================
# 06. EXPRESSROUTE CIRCUIT CONFIGURATION
# ============================================================

variable "expressroute_service_provider" {
  description = "Connectivity provider responsible for the ExpressRoute circuit."
  type        = string
}

variable "expressroute_peering_location" {
  description = "Provider-supported ExpressRoute peering location."
  type        = string
}

variable "expressroute_bandwidth" {
  description = "ExpressRoute circuit bandwidth in Mbps."
  type        = number
  default     = 1000
}

variable "expressroute_sku_tier" {
  description = "ExpressRoute circuit service tier."
  type        = string
  default     = "Standard"
}

variable "expressroute_sku_family" {
  description = "ExpressRoute circuit billing model."
  type        = string
  default     = "MeteredData"
}


# ============================================================
# 07. EXPRESSROUTE PRIVATE PEERING CONFIGURATION
# ============================================================

variable "expressroute_primary_peer_prefix" {
  description = "Address prefix for the primary ExpressRoute BGP session."
  type        = string
  default     = "192.168.250.0/30"
}

variable "expressroute_secondary_peer_prefix" {
  description = "Address prefix for the secondary ExpressRoute BGP session."
  type        = string
  default     = "192.168.250.4/30"
}

variable "expressroute_vlan_id" {
  description = "VLAN ID assigned to ExpressRoute private peering."
  type        = number
  default     = 200
}


# ============================================================
# 08. EXPRESSROUTE GATEWAY CONFIGURATION
# ============================================================

variable "expressroute_gateway_sku" {
  description = "SKU of the Azure ExpressRoute Gateway."
  type        = string
  default     = "ErGw1AZ"
}


# ============================================================
# 09. AZURE FIREWALL CONFIGURATION
# ============================================================

variable "firewall_sku_tier" {
  description = "Azure Firewall and Firewall Policy service tier."
  type        = string
  default     = "Standard"
}

variable "firewall_threat_intelligence_mode" {
  description = "Threat intelligence operating mode of the Firewall Policy."
  type        = string
  default     = "Alert"
}


# ============================================================
# 10. WINDOWS VIRTUAL MACHINE CONFIGURATION
# ============================================================

variable "vm_size" {
  description = "Compute size of the Windows Server virtual machine."
  type        = string
  default     = "Standard_D2s_v5"
}

variable "vm_admin_username" {
  description = "Local administrator username of the Windows virtual machine."
  type        = string
}

variable "vm_admin_password" {
  description = "Local administrator password of the Windows virtual machine."
  type        = string
  sensitive   = true
}


# ============================================================
# 11. AZURE BASTION CONFIGURATION
# ============================================================

variable "bastion_sku" {
  description = "Service tier of the Azure Bastion host."
  type        = string
  default     = "Standard"
}


# ============================================================
# 12. AZURE KEY VAULT CONFIGURATION
# ============================================================

variable "key_vault_sku" {
  description = "Service tier of Azure Key Vault."
  type        = string
  default     = "standard"
}


# ============================================================
# 13. LOG ANALYTICS CONFIGURATION
# ============================================================

variable "log_analytics_retention_days" {
  description = "Log retention period of the central Log Analytics workspace."
  type        = number
  default     = 90
}