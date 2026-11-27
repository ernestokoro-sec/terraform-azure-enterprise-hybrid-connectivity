# ============================================================
# 01. PROJECT CONFIGURATION
# ============================================================

project_name = "hybrid"
environment  = "prod"
location     = "uksouth"


# ============================================================
# 02. VIRTUAL NETWORK ADDRESS SPACES
# ============================================================

hub_address_space   = ["10.10.0.0/16"]
spoke_address_space = ["10.11.0.0/16"]


# ============================================================
# 03. HUB VNET SUBNETS
# ============================================================

hub_subnets = {
  GatewaySubnet        = ["10.10.0.0/26"]
  AzureFirewallSubnet  = ["10.10.1.0/26"]
  AzureBastionSubnet   = ["10.10.2.0/26"]
  ManagementSubnet     = ["10.10.3.0/24"]
  SharedServicesSubnet = ["10.10.4.0/24"]
}


# ============================================================
# 04. SPOKE VNET SUBNETS
# ============================================================

spoke_subnets = {
  WebSubnet             = ["10.11.1.0/24"]
  ApplicationSubnet     = ["10.11.2.0/24"]
  DatabaseSubnet        = ["10.11.3.0/24"]
  PrivateEndpointSubnet = ["10.11.4.0/24"]
}


# ============================================================
# 05. ON-PREMISES NETWORK ADDRESS SPACES
# ============================================================

hq_address_space    = ["10.100.0.0/16"]
local_address_space = ["10.200.0.0/16"]


# ============================================================
# 06. BGP CONFIGURATION
# ============================================================

onprem_bgp_asn            = 65010
azure_vpn_bgp_asn         = 65515
hq_bgp_peering_address    = "172.16.2.1"
local_bgp_peering_address = "172.16.1.1"


# ============================================================
# 07. ACTIVE-ACTIVE VPN GATEWAY
# ============================================================

vpn_gateway_sku = "VpnGw1AZ"


# ============================================================
# 08. EXPRESSROUTE CIRCUIT
# ============================================================

expressroute_bandwidth  = 1000
expressroute_sku_tier   = "Standard"
expressroute_sku_family = "MeteredData"


# ============================================================
# 09. EXPRESSROUTE PRIVATE PEERING
# ============================================================

expressroute_primary_peer_prefix   = "192.168.250.0/30"
expressroute_secondary_peer_prefix = "192.168.250.4/30"
expressroute_vlan_id               = 200


# ============================================================
# 10. EXPRESSROUTE GATEWAY
# ============================================================

expressroute_gateway_sku = "ErGw1AZ"


# ============================================================
# 11. AZURE FIREWALL
# ============================================================

firewall_sku_tier                 = "Standard"
firewall_threat_intelligence_mode = "Alert"


# ============================================================
# 12. WINDOWS VIRTUAL MACHINE
# ============================================================

vm_size           = "Standard_D2s_v5"
vm_admin_username = "azureadmin"


# ============================================================
# 13. AZURE BASTION
# ============================================================

bastion_sku = "Standard"


# ============================================================
# 14. AZURE KEY VAULT
# ============================================================

key_vault_sku = "standard"


# ============================================================
# 15. LOG ANALYTICS
# ============================================================

log_analytics_retention_days = 90