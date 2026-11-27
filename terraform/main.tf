# ============================================================
# 01. AZURE CLIENT CONFIGURATION
# ============================================================

data "azurerm_client_config" "current" {}


# ============================================================
# 02. RESOURCE GROUP
# ============================================================

module "resource_group" {
  source = "./modules/resource-group"

  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.tags
}


# ============================================================
# 03. HUB AND SPOKE VIRTUAL NETWORKS
# ============================================================

module "hub_network" {
  source = "./modules/network"

  name                = "${local.name_prefix}-hub-vnet"
  location            = var.location
  resource_group_name = module.resource_group.name
  address_space       = var.hub_address_space

  tags = local.tags
}

module "spoke_network" {
  source = "./modules/network"

  name                = "${local.name_prefix}-spoke-vnet"
  location            = var.location
  resource_group_name = module.resource_group.name
  address_space       = var.spoke_address_space

  tags = local.tags
}


# ============================================================
# 04. HUB AND SPOKE SUBNETS
# ============================================================

module "hub_subnets" {
  source = "./modules/subnets"

  resource_group_name  = module.resource_group.name
  virtual_network_name = module.hub_network.name
  subnets              = var.hub_subnets
}

module "spoke_subnets" {
  source = "./modules/subnets"

  resource_group_name  = module.resource_group.name
  virtual_network_name = module.spoke_network.name
  subnets              = var.spoke_subnets

  private_endpoint_network_policies = {
    PrivateEndpointSubnet = "Enabled"
  }
}


# ============================================================
# 05. PUBLIC IP ADDRESSES
# ============================================================

# Public IP for the ExpressRoute Gateway.
module "expressroute_public_ip" {
  source = "./modules/public-ip"

  name                = "${local.name_prefix}-er-pip"
  location            = var.location
  resource_group_name = module.resource_group.name

  tags = local.tags
}

# Public IP for VPN Gateway instance 01.
module "vpn_public_ip_1" {
  source = "./modules/public-ip"

  name                = "${local.name_prefix}-vpn-pip-01"
  location            = var.location
  resource_group_name = module.resource_group.name

  tags = local.tags
}

# Public IP for VPN Gateway instance 02.
module "vpn_public_ip_2" {
  source = "./modules/public-ip"

  name                = "${local.name_prefix}-vpn-pip-02"
  location            = var.location
  resource_group_name = module.resource_group.name

  tags = local.tags
}

# Public IP for Azure Firewall.
module "firewall_public_ip" {
  source = "./modules/public-ip"

  name                = "${local.name_prefix}-fw-pip"
  location            = var.location
  resource_group_name = module.resource_group.name

  tags = local.tags
}

# Public IP for Azure Bastion.
module "bastion_public_ip" {
  source = "./modules/public-ip"

  name                = "${local.name_prefix}-bas-pip"
  location            = var.location
  resource_group_name = module.resource_group.name

  tags = local.tags
}


# ============================================================
# 06. EXPRESSROUTE CIRCUIT
# ============================================================

module "expressroute_circuit" {
  source = "./modules/expressroute-circuit"

  name                  = "${local.name_prefix}-er-circuit"
  location              = var.location
  resource_group_name   = module.resource_group.name
  service_provider_name = var.expressroute_service_provider
  peering_location      = var.expressroute_peering_location
  bandwidth_in_mbps     = var.expressroute_bandwidth

  sku_tier   = var.expressroute_sku_tier
  sku_family = var.expressroute_sku_family

  tags = local.tags
}


# ============================================================
# 07. EXPRESSROUTE PRIVATE PEERING
# ============================================================

module "expressroute_peering" {
  source = "./modules/expressroute-peering"

  express_route_circuit_name = module.expressroute_circuit.name
  resource_group_name        = module.resource_group.name

  peer_asn                      = var.onprem_bgp_asn
  primary_peer_address_prefix   = var.expressroute_primary_peer_prefix
  secondary_peer_address_prefix = var.expressroute_secondary_peer_prefix
  vlan_id                       = var.expressroute_vlan_id
}


# ============================================================
# 08. EXPRESSROUTE GATEWAY
# ============================================================

module "expressroute_gateway" {
  source = "./modules/expressroute-gateway"

  name                = "${local.name_prefix}-er-gw"
  location            = var.location
  resource_group_name = module.resource_group.name
  sku                 = var.expressroute_gateway_sku

  gateway_subnet_id = module.hub_subnets.subnet_ids["GatewaySubnet"]

  public_ip_address_id = module.expressroute_public_ip.id

  tags = local.tags
}


# ============================================================
# 09. EXPRESSROUTE CONNECTION
# ============================================================

module "expressroute_connection" {
  source = "./modules/expressroute-connection"

  name                = "${local.name_prefix}-er-connection"
  location            = var.location
  resource_group_name = module.resource_group.name

  virtual_network_gateway_id = module.expressroute_gateway.id
  express_route_circuit_id   = module.expressroute_circuit.id

  routing_weight = 0

  tags = local.tags

  depends_on = [
    module.expressroute_peering
  ]
}


# ============================================================
# 10. ACTIVE-ACTIVE VPN GATEWAY
# ============================================================

module "vpn_gateway" {
  source = "./modules/vpn-gateway"

  name                = "${local.name_prefix}-vpn-gw"
  location            = var.location
  resource_group_name = module.resource_group.name
  sku                 = var.vpn_gateway_sku

  gateway_subnet_id = module.hub_subnets.subnet_ids["GatewaySubnet"]

  public_ip_address_id_1 = module.vpn_public_ip_1.id
  public_ip_address_id_2 = module.vpn_public_ip_2.id

  bgp_asn = var.azure_vpn_bgp_asn

  tags = local.tags

  # Avoid simultaneous gateway provisioning in GatewaySubnet.
  depends_on = [
    module.expressroute_gateway
  ]
}


# ============================================================
# 11. HQ LOCAL NETWORK GATEWAY
# ============================================================

module "hq_local_network_gateway" {
  source = "./modules/local-network-gateway"

  name                = "${local.name_prefix}-hq-lng"
  location            = var.location
  resource_group_name = module.resource_group.name

  gateway_address     = var.hq_public_ip
  bgp_asn             = var.onprem_bgp_asn
  bgp_peering_address = var.hq_bgp_peering_address

  tags = local.tags
}


# ============================================================
# 12. LOCAL SITE LOCAL NETWORK GATEWAY
# ============================================================

module "local_local_network_gateway" {
  source = "./modules/local-network-gateway"

  name                = "${local.name_prefix}-local-lng"
  location            = var.location
  resource_group_name = module.resource_group.name

  gateway_address     = var.local_public_ip
  bgp_asn             = var.onprem_bgp_asn
  bgp_peering_address = var.local_bgp_peering_address

  tags = local.tags
}


# ============================================================
# 13. HQ SITE-TO-SITE VPN CONNECTION
# ============================================================

module "hq_vpn_connection" {
  source = "./modules/vpn-connection"

  name                = "${local.name_prefix}-hq-vpn"
  location            = var.location
  resource_group_name = module.resource_group.name

  virtual_network_gateway_id = module.vpn_gateway.id
  local_network_gateway_id   = module.hq_local_network_gateway.id

  shared_key = var.hq_vpn_shared_key

  tags = local.tags
}


# ============================================================
# 14. LOCAL SITE-TO-SITE VPN CONNECTION
# ============================================================

module "local_vpn_connection" {
  source = "./modules/vpn-connection"

  name                = "${local.name_prefix}-local-vpn"
  location            = var.location
  resource_group_name = module.resource_group.name

  virtual_network_gateway_id = module.vpn_gateway.id
  local_network_gateway_id   = module.local_local_network_gateway.id

  shared_key = var.local_vpn_shared_key

  tags = local.tags
}


# ============================================================
# 15. HUB-TO-SPOKE VNET PEERING
# ============================================================

module "hub_to_spoke_peering" {
  source = "./modules/vnet-peering"

  name                      = "${local.name_prefix}-hub-to-spoke"
  resource_group_name       = module.resource_group.name
  virtual_network_name      = module.hub_network.name
  remote_virtual_network_id = module.spoke_network.id

  allow_gateway_transit = true
  use_remote_gateways   = false

  depends_on = [
    module.expressroute_gateway,
    module.vpn_gateway
  ]
}


# ============================================================
# 16. SPOKE-TO-HUB VNET PEERING
# ============================================================

module "spoke_to_hub_peering" {
  source = "./modules/vnet-peering"

  name                      = "${local.name_prefix}-spoke-to-hub"
  resource_group_name       = module.resource_group.name
  virtual_network_name      = module.spoke_network.name
  remote_virtual_network_id = module.hub_network.id

  allow_gateway_transit = false
  use_remote_gateways   = true

  depends_on = [
    module.hub_to_spoke_peering
  ]
}


# ============================================================
# 17. AZURE FIREWALL POLICY
# ============================================================

module "firewall_policy" {
  source = "./modules/firewall-policy"

  name                = "${local.name_prefix}-fw-policy"
  location            = var.location
  resource_group_name = module.resource_group.name

  sku                      = var.firewall_sku_tier
  threat_intelligence_mode = var.firewall_threat_intelligence_mode

  network_rule_collections = [
    {
      name     = "allow-approved-hybrid-traffic"
      priority = 100
      action   = "Allow"

      rules = [
        {
          name      = "allow-onprem-to-application-https"
          protocols = ["TCP"]

          source_addresses = concat(
            var.hq_address_space,
            var.local_address_space
          )

          destination_addresses = var.spoke_subnets["ApplicationSubnet"]
          destination_ports     = ["443"]
        },
        {
          name      = "allow-application-to-onprem-https"
          protocols = ["TCP"]

          source_addresses = var.spoke_subnets["ApplicationSubnet"]

          destination_addresses = concat(
            var.hq_address_space,
            var.local_address_space
          )

          destination_ports = ["443"]
        },
        {
          name      = "allow-onprem-to-application-icmp"
          protocols = ["ICMP"]

          source_addresses = concat(
            var.hq_address_space,
            var.local_address_space
          )

          destination_addresses = var.spoke_subnets["ApplicationSubnet"]
          destination_ports     = ["*"]
        },
        {
          name      = "allow-application-to-onprem-icmp"
          protocols = ["ICMP"]

          source_addresses = var.spoke_subnets["ApplicationSubnet"]

          destination_addresses = concat(
            var.hq_address_space,
            var.local_address_space
          )

          destination_ports = ["*"]
        }
      ]
    }
  ]

  tags = local.tags
}


# ============================================================
# 18. AZURE FIREWALL
# ============================================================

module "azure_firewall" {
  source = "./modules/azure-firewall"

  name                = "${local.name_prefix}-fw"
  location            = var.location
  resource_group_name = module.resource_group.name

  sku_name = "AZFW_VNet"
  sku_tier = var.firewall_sku_tier

  subnet_id = module.hub_subnets.subnet_ids["AzureFirewallSubnet"]

  public_ip_address_id = module.firewall_public_ip.id
  firewall_policy_id   = module.firewall_policy.id

  tags = local.tags
}


# ============================================================
# 19. GATEWAY SUBNET ROUTE TABLE
# ============================================================

# Redirect inbound hybrid traffic towards Azure Firewall.
# Preserve BGP route propagation on GatewaySubnet.

module "gateway_route_table" {
  source = "./modules/route-tables"

  name                = "${local.name_prefix}-gateway-rt"
  location            = var.location
  resource_group_name = module.resource_group.name

  bgp_route_propagation_enabled = true

  routes = [
    {
      name                   = "spoke-via-firewall"
      address_prefix         = var.spoke_address_space[0]
      next_hop_type          = "VirtualAppliance"
      next_hop_in_ip_address = module.azure_firewall.private_ip_address
    }
  ]

  subnet_ids = {
    GatewaySubnet = module.hub_subnets.subnet_ids["GatewaySubnet"]
  }

  tags = local.tags

  depends_on = [
    module.expressroute_gateway,
    module.vpn_gateway,
    module.spoke_to_hub_peering
  ]
}


# ============================================================
# 20. AZURE FIREWALL ROUTE TABLE
# ============================================================

# Allow Azure Firewall to learn on-premises routes dynamically.
# Do not statically pin on-premises routes to either gateway.

module "firewall_route_table" {
  source = "./modules/route-tables"

  name                = "${local.name_prefix}-firewall-rt"
  location            = var.location
  resource_group_name = module.resource_group.name

  bgp_route_propagation_enabled = true

  routes = []

  subnet_ids = {
    AzureFirewallSubnet = module.hub_subnets.subnet_ids["AzureFirewallSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 21. SPOKE WORKLOAD ROUTE TABLES
# ============================================================

# Prevent BGP routes from bypassing centralised inspection.
# Forward on-premises and default traffic to Azure Firewall.

module "spoke_workload_route_tables" {
  source = "./modules/route-tables"

  for_each = toset([
    "WebSubnet",
    "ApplicationSubnet",
    "DatabaseSubnet",
    "PrivateEndpointSubnet"
  ])

  name                = "${local.name_prefix}-${lower(each.key)}-rt"
  location            = var.location
  resource_group_name = module.resource_group.name

  bgp_route_propagation_enabled = false

  routes = concat(
    [
      for index, prefix in var.hq_address_space : {
        name                   = "hq-via-firewall-${index}"
        address_prefix         = prefix
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = module.azure_firewall.private_ip_address
      }
    ],
    [
      for index, prefix in var.local_address_space : {
        name                   = "local-via-firewall-${index}"
        address_prefix         = prefix
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = module.azure_firewall.private_ip_address
      }
    ],
    [
      {
        name                   = "default-via-firewall"
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = module.azure_firewall.private_ip_address
      }
    ]
  )

  subnet_ids = {
    (each.key) = module.spoke_subnets.subnet_ids[each.key]
  }

  tags = local.tags
}


# ============================================================
# 22. WEB SUBNET NSG
# ============================================================

module "web_nsg" {
  source = "./modules/nsg"

  name                = "${local.name_prefix}-web-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name

  security_rules = [
    {
      name                       = "deny-unapproved-inbound"
      priority                   = 4000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
      destination_port_range     = "*"
    }
  ]

  subnet_ids = {
    WebSubnet = module.spoke_subnets.subnet_ids["WebSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 23. APPLICATION SUBNET NSG
# ============================================================

module "application_nsg" {
  source = "./modules/nsg"

  name                = "${local.name_prefix}-app-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name

  security_rules = concat(
    [
      {
        name                       = "allow-bastion-rdp"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_address_prefix      = var.hub_subnets["AzureBastionSubnet"][0]
        destination_address_prefix = var.spoke_subnets["ApplicationSubnet"][0]
        destination_port_range     = "3389"
      },
      {
        name                       = "allow-web-to-application"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_address_prefix      = var.spoke_subnets["WebSubnet"][0]
        destination_address_prefix = var.spoke_subnets["ApplicationSubnet"][0]
        destination_port_range     = "443"
      }
    ],
    [
      for index, prefix in concat(
        var.hq_address_space,
        var.local_address_space
        ) : {
        name                       = "allow-hybrid-https-${index}"
        priority                   = 200 + index
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_address_prefix      = prefix
        destination_address_prefix = var.spoke_subnets["ApplicationSubnet"][0]
        destination_port_range     = "443"
      }
    ],
    [
      for index, prefix in concat(
        var.hq_address_space,
        var.local_address_space
        ) : {
        name                       = "allow-hybrid-icmp-${index}"
        priority                   = 300 + index
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Icmp"
        source_address_prefix      = prefix
        destination_address_prefix = var.spoke_subnets["ApplicationSubnet"][0]
        destination_port_range     = "*"
      }
    ],
    [
      {
        name                       = "deny-unapproved-inbound"
        priority                   = 4000
        direction                  = "Inbound"
        access                     = "Deny"
        protocol                   = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        destination_port_range     = "*"
      }
    ]
  )

  subnet_ids = {
    ApplicationSubnet = module.spoke_subnets.subnet_ids["ApplicationSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 24. DATABASE SUBNET NSG
# ============================================================

module "database_nsg" {
  source = "./modules/nsg"

  name                = "${local.name_prefix}-db-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name

  security_rules = [
    {
      name                       = "allow-application-to-database"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_address_prefix      = var.spoke_subnets["ApplicationSubnet"][0]
      destination_address_prefix = var.spoke_subnets["DatabaseSubnet"][0]
      destination_port_range     = "1433"
    },
    {
      name                       = "deny-unapproved-inbound"
      priority                   = 4000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
      destination_port_range     = "*"
    }
  ]

  subnet_ids = {
    DatabaseSubnet = module.spoke_subnets.subnet_ids["DatabaseSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 25. MANAGEMENT SUBNET NSG
# ============================================================

module "management_nsg" {
  source = "./modules/nsg"

  name                = "${local.name_prefix}-mgmt-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name

  security_rules = [
    {
      name                       = "allow-bastion-rdp"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_address_prefix      = var.hub_subnets["AzureBastionSubnet"][0]
      destination_address_prefix = var.hub_subnets["ManagementSubnet"][0]
      destination_port_range     = "3389"
    },
    {
      name                       = "deny-unapproved-inbound"
      priority                   = 4000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
      destination_port_range     = "*"
    }
  ]

  subnet_ids = {
    ManagementSubnet = module.hub_subnets.subnet_ids["ManagementSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 26. SHARED SERVICES SUBNET NSG
# ============================================================

module "shared_services_nsg" {
  source = "./modules/nsg"

  name                = "${local.name_prefix}-shared-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name

  security_rules = [
    {
      name                       = "deny-unapproved-inbound"
      priority                   = 4000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
      destination_port_range     = "*"
    }
  ]

  subnet_ids = {
    SharedServicesSubnet = module.hub_subnets.subnet_ids["SharedServicesSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 27. PRIVATE ENDPOINT SUBNET NSG
# ============================================================

module "private_endpoint_nsg" {
  source = "./modules/nsg"

  name                = "${local.name_prefix}-pe-nsg"
  location            = var.location
  resource_group_name = module.resource_group.name

  security_rules = [
    {
      name                       = "allow-application-to-private-endpoint"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_address_prefix      = var.spoke_subnets["ApplicationSubnet"][0]
      destination_address_prefix = var.spoke_subnets["PrivateEndpointSubnet"][0]
      destination_port_range     = "443"
    },
    {
      name                       = "deny-unapproved-inbound"
      priority                   = 4000
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
      destination_port_range     = "*"
    }
  ]

  subnet_ids = {
    PrivateEndpointSubnet = module.spoke_subnets.subnet_ids["PrivateEndpointSubnet"]
  }

  tags = local.tags
}


# ============================================================
# 28. WINDOWS VIRTUAL MACHINE
# ============================================================

module "virtual_machine" {
  source = "./modules/virtual-machine"

  name                = "${local.name_prefix}-vm"
  location            = var.location
  resource_group_name = module.resource_group.name

  subnet_id = module.spoke_subnets.subnet_ids["ApplicationSubnet"]

  vm_size            = var.vm_size
  admin_username     = var.vm_admin_username
  admin_password     = var.vm_admin_password
  private_ip_address = "10.11.2.10"

  os_disk_storage_account_type = "StandardSSD_LRS"

  tags = local.tags

  depends_on = [
    module.application_nsg,
    module.spoke_workload_route_tables,
    module.spoke_to_hub_peering
  ]
}


# ============================================================
# 29. AZURE BASTION
# ============================================================

module "bastion" {
  source = "./modules/bastion"

  name                = "${local.name_prefix}-bastion"
  location            = var.location
  resource_group_name = module.resource_group.name

  subnet_id = module.hub_subnets.subnet_ids["AzureBastionSubnet"]

  public_ip_address_id = module.bastion_public_ip.id

  sku                = var.bastion_sku
  copy_paste_enabled = true
  file_copy_enabled  = false
  ip_connect_enabled = true
  tunneling_enabled  = true
  scale_units        = 2

  tags = local.tags
}


# ============================================================
# 30. AZURE KEY VAULT
# ============================================================

module "key_vault" {
  source = "./modules/key-vault"

  # Use a subscription-derived suffix to reduce naming collisions.
  name = "${local.name_prefix}-kv-${substr(md5(var.subscription_id), 0, 6)}"

  location            = var.location
  resource_group_name = module.resource_group.name
  tenant_id           = data.azurerm_client_config.current.tenant_id

  sku_name = var.key_vault_sku

  enable_rbac_authorization     = true
  purge_protection_enabled      = true
  soft_delete_retention_days    = 90
  public_network_access_enabled = false

  tags = local.tags
}


# ============================================================
# 31. KEY VAULT PRIVATE DNS ZONE
# ============================================================

resource "azurerm_private_dns_zone" "key_vault" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = module.resource_group.name

  tags = local.tags
}


# ============================================================
# 32. PRIVATE DNS ZONE VNET LINKS
# ============================================================

# Enable private Key Vault DNS resolution in the Hub VNet.

resource "azurerm_private_dns_zone_virtual_network_link" "hub" {
  name                  = "${local.name_prefix}-hub-kv-dns-link"
  resource_group_name   = module.resource_group.name
  private_dns_zone_name = azurerm_private_dns_zone.key_vault.name
  virtual_network_id    = module.hub_network.id

  registration_enabled = false

  tags = local.tags
}

# Enable private Key Vault DNS resolution in the Spoke VNet.

resource "azurerm_private_dns_zone_virtual_network_link" "spoke" {
  name                  = "${local.name_prefix}-spoke-kv-dns-link"
  resource_group_name   = module.resource_group.name
  private_dns_zone_name = azurerm_private_dns_zone.key_vault.name
  virtual_network_id    = module.spoke_network.id

  registration_enabled = false

  tags = local.tags
}


# ============================================================
# 33. KEY VAULT PRIVATE ENDPOINT
# ============================================================

resource "azurerm_private_endpoint" "key_vault" {
  name                = "${local.name_prefix}-kv-pe"
  location            = var.location
  resource_group_name = module.resource_group.name

  subnet_id = module.spoke_subnets.subnet_ids["PrivateEndpointSubnet"]

  private_service_connection {
    name                           = "${local.name_prefix}-kv-psc"
    private_connection_resource_id = module.key_vault.id
    subresource_names              = ["vault"]
    is_manual_connection           = false
  }

  ip_configuration {
    name               = "key-vault-ipconfig"
    private_ip_address = "10.11.4.10"
    subresource_name   = "vault"
    member_name        = "default"
  }

  private_dns_zone_group {
    name = "key-vault-dns-zone-group"

    private_dns_zone_ids = [
      azurerm_private_dns_zone.key_vault.id
    ]
  }

  tags = local.tags

  depends_on = [
    module.private_endpoint_nsg
  ]
}


# ============================================================
# 34. MANAGED IDENTITY RBAC ROLE ASSIGNMENT
# ============================================================

# Grant the Windows VM permission to read Key Vault secrets.

resource "azurerm_role_assignment" "vm_key_vault_access" {
  scope                = module.key_vault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = module.virtual_machine.principal_id
  principal_type       = "ServicePrincipal"

  skip_service_principal_aad_check = true
}


# ============================================================
# 35. LOG ANALYTICS WORKSPACE
# ============================================================

module "log_analytics" {
  source = "./modules/log-analytics"

  name                = "${local.name_prefix}-law"
  location            = var.location
  resource_group_name = module.resource_group.name

  sku                           = "PerGB2018"
  retention_in_days             = var.log_analytics_retention_days
  local_authentication_disabled = true

  internet_ingestion_enabled = true
  internet_query_enabled     = true

  tags = local.tags
}


# ============================================================
# 36. MONITORED RESOURCE DEFINITIONS
# ============================================================

locals {
  monitored_resources = {
    azure_firewall = {
      resource_id      = module.azure_firewall.id
      destination_type = "Dedicated"
    }

    vpn_gateway = {
      resource_id      = module.vpn_gateway.id
      destination_type = null
    }

    expressroute_circuit = {
      resource_id      = module.expressroute_circuit.id
      destination_type = null
    }

    expressroute_gateway = {
      resource_id      = module.expressroute_gateway.id
      destination_type = null
    }

    key_vault = {
      resource_id      = module.key_vault.id
      destination_type = null
    }

    bastion = {
      resource_id      = module.bastion.id
      destination_type = null
    }
  }
}


# ============================================================
# 37. DISCOVER SUPPORTED DIAGNOSTIC CATEGORIES
# ============================================================

data "azurerm_monitor_diagnostic_categories" "this" {
  for_each = local.monitored_resources

  resource_id = each.value.resource_id
}


# ============================================================
# 38. CENTRALISED DIAGNOSTIC SETTINGS
# ============================================================

module "diagnostic_settings" {
  source = "./modules/diagnostic-settings"

  for_each = local.monitored_resources

  name = "${local.name_prefix}-${replace(each.key, "_", "-")}-diag"

  target_resource_id         = each.value.resource_id
  log_analytics_workspace_id = module.log_analytics.id

  log_categories = toset(
    data.azurerm_monitor_diagnostic_categories.this[each.key].log_category_types
  )

  metric_categories = toset(
    data.azurerm_monitor_diagnostic_categories.this[each.key].metrics
  )

  log_analytics_destination_type = each.value.destination_type
}