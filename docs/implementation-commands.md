# Enterprise Hybrid Connectivity – Implementation Commands

## 1. Repository initialization

**Technology:** PowerShell, Git and VS Code CLI.

**Execution location:** Local PowerShell terminal.

```powershell
# Navigate to the current user's home directory.
cd $HOME

# Create the independent project directory.
New-Item -ItemType Directory -Name terraform-azure-enterprise-hybrid-connectivity

# Navigate into the newly created project directory.
cd terraform-azure-enterprise-hybrid-connectivity

# Initialize a local Git repository with main as the default branch.
git init -b main

# Open the current project directory in Visual Studio Code.
code .
```

## 2. Project directory creation

**Technology:** PowerShell.

**Execution location:** Repository root.

```powershell
# Define an array containing the required project directory paths.
$directories = @(
    ".github/workflows",
    "bootstrap",
    "terraform/env/prod",
    "terraform/modules",
    "on-premises",
    "docs"
)

# Iterate through each directory path in the array.
foreach ($directory in $directories) {

    # Create each directory, including missing parent directories, without failing if it already exists.
    New-Item -ItemType Directory -Path $directory -Force
}
```

### Directory purposes

| Directory | Purpose |
|---|---|
| `.github/workflows` | Stores GitHub Actions CI/CD workflows. |
| `bootstrap` | Contains Terraform configuration for provisioning the remote state backend. |
| `terraform/env/prod` | Stores production-specific Terraform variable values. |
| `terraform/modules` | Contains reusable Terraform infrastructure modules developed for this project. |
| `on-premises` | Stores FortiGate, IPsec VPN and BGP configurations. |
| `docs` | Stores architecture, implementation, verification and troubleshooting documentation. |

## 3. Terraform module creation

**Technology:** PowerShell.

**Execution location:** Repository root.

```powershell
# Define an array containing all 21 Terraform module names.
$modules = @(
    "resource-group",
    "network",
    "subnets",
    "public-ip",
    "vnet-peering",
    "expressroute-circuit",
    "expressroute-peering",
    "expressroute-gateway",
    "expressroute-connection",
    "vpn-gateway",
    "local-network-gateway",
    "vpn-connection",
    "azure-firewall",
    "firewall-policy",
    "route-tables",
    "nsg",
    "virtual-machine",
    "bastion",
    "key-vault",
    "log-analytics",
    "diagnostic-settings"
)

# Iterate through each Terraform module in the array.
foreach ($module in $modules) {

    # Construct the directory path for the current module.
    $path = "terraform/modules/$module"

    # Create the directory for the current Terraform module.
    New-Item -ItemType Directory -Path $path -Force

    # Iterate through the three standard Terraform module filenames.
    foreach ($file in @("main.tf", "variables.tf", "outputs.tf")) {

        # Create each Terraform configuration file inside the current module directory.
        New-Item -ItemType File -Path "$path/$file"
    }
}
```

### Standard module files

| File | Purpose |
|---|---|
| `main.tf` | Defines the infrastructure resources managed by the module. |
| `variables.tf` | Declares the input variables accepted by the module. |
| `outputs.tf` | Exposes resource attributes for consumption by other modules or the root configuration. |

## 4. Root configuration and supporting files

**Technology:** PowerShell.

**Execution location:** Repository root.

```powershell
# Define an array containing the root configuration and supporting file paths.
$files = @(
    "README.md",
    ".gitignore",
    ".github/workflows/terraform.yml",
    "bootstrap/main.tf",
    "bootstrap/variables.tf",
    "bootstrap/outputs.tf",
    "terraform/main.tf",
    "terraform/variables.tf",
    "terraform/outputs.tf",
    "terraform/locals.tf",
    "terraform/providers.tf",
    "terraform/versions.tf",
    "terraform/backend.tf",
    "terraform/env/prod/prod.tfvars",
    "on-premises/hq-fortigate.conf",
    "on-premises/local-fortigate.conf",
    "docs/architecture.md",
    "docs/ip-addressing.md",
    "docs/routing-design.md",
    "docs/traffic-flow.md",
    "docs/failover-testing.md",
    "docs/troubleshooting.md"
)

# Iterate through each file path in the array.
foreach ($file in $files) {

    # Create an empty file at the specified path.
    New-Item -ItemType File -Path $file
}
```

### Root configuration and supporting file purposes

| File | Purpose |
|---|---|
| `README.md` | Provides the project overview, architecture and deployment instructions. |
| `.gitignore` | Prevents sensitive, temporary and unnecessary files from being tracked by Git. |
| `terraform.yml` | Defines the GitHub Actions CI/CD workflow. |
| `bootstrap/main.tf` | Defines the Azure resources required for remote Terraform state storage. |
| `bootstrap/variables.tf` | Declares input variables for backend infrastructure provisioning. |
| `bootstrap/outputs.tf` | Exposes the provisioned backend resource attributes. |
| `terraform/main.tf` | Calls and integrates the individual infrastructure modules. |
| `terraform/variables.tf` | Declares root-level input variables. |
| `terraform/outputs.tf` | Exposes infrastructure deployment outputs. |
| `terraform/locals.tf` | Defines reusable local values, naming conventions and resource tags. |
| `terraform/providers.tf` | Configures the AzureRM provider and authentication parameters. |
| `terraform/versions.tf` | Defines supported Terraform and provider version constraints. |
| `terraform/backend.tf` | Configures the Azure Storage remote state backend. |
| `prod.tfvars` | Supplies production-specific input variable values. |
| `hq-fortigate.conf` | Contains the HQ FortiGate connectivity, security and routing configuration. |
| `local-fortigate.conf` | Contains the Local Site FortiGate connectivity, security and routing configuration. |
| `architecture.md` | Documents the enterprise hybrid connectivity architecture. |
| `ip-addressing.md` | Documents network prefixes, subnets and interface addresses. |
| `routing-design.md` | Documents BGP advertisements, routing preferences and UDRs. |
| `traffic-flow.md` | Documents traffic paths during normal operation and failover. |
| `failover-testing.md` | Documents redundancy, failover and failback test procedures and results. |
| `troubleshooting.md` | Records implementation issues, root causes and resolutions. |

## 5. Additional documentation files

**Technology:** PowerShell.

**Execution location:** Repository root.

```powershell
# Define an array containing the additional technical documentation file paths.
$files = @(
    "docs/implementation-commands.md",
    "docs/verification-commands.md",
    "docs/fortigate-configuration.md",
    "docs/deployment-guide.md",
    "docs/cleanup-guide.md"
)

# Iterate through each documentation file path.
foreach ($file in $files) {

    # Create an empty documentation file at the specified path.
    New-Item -ItemType File -Path $file
}
```

### Documentation file purposes

| File | Purpose |
|---|---|
| `implementation-commands.md` | Records all implementation commands and their purposes. |
| `verification-commands.md` | Records validation commands, expected results and actual test results. |
| `fortigate-configuration.md` | Documents FortiGate interfaces, IPsec tunnels, BGP and security policies. |
| `deployment-guide.md` | Documents prerequisites and the complete infrastructure deployment procedure. |
| `cleanup-guide.md` | Documents safe infrastructure decommissioning and resource removal. |

## 6. Terraform foundation

**Technology:** VS Code CLI.

**Execution location:** Repository root.

```powershell
# Open the Terraform version, provider, backend and local configuration files in VS Code.
code terraform/versions.tf terraform/providers.tf terraform/backend.tf terraform/locals.tf
```

**Provider baseline:** HashiCorp AzureRM 4.x.

| Configuration file | Purpose |
|---|---|
| `versions.tf` | Controls Terraform and provider version compatibility. |
| `providers.tf` | Configures communication and authentication with Azure. |
| `backend.tf` | Defines remote Terraform state storage. |
| `locals.tf` | Centralises naming conventions, resource tags and reusable expressions. |

## 7. Project structure verification

**Technology:** Windows CLI, executed from PowerShell.

**Execution location:** Repository root.

```powershell
# Display the complete project directory hierarchy, including all files.
tree /F
```

**Expected result:** All 21 Terraform module directories, root configuration files, environment files, documentation files and on-premises configuration files are displayed.

---

# Open the production environment variable file.
code ./terraform/env/prod/prod.tfvars

# Open the verification command documentation.
code ./docs/verification-commands.md

# Open the implementation command documentation.
code ./docs/implementation-commands.md

## VPN Gateway module implementation

**Technology:** VS Code CLI.

**Execution location:** Repository root.

```powershell
# Open the VPN Gateway input variables file.
code terraform/modules/vpn-gateway/variables.tf

# Open the VPN Gateway resource configuration file.
code terraform/modules/vpn-gateway/main.tf

# Open the VPN Gateway outputs file.
code terraform/modules/vpn-gateway/outputs.tf
```

### Configuration baseline

- SKU: VpnGw1AZ.
- Gateway mode: Active-active.
- VPN type: RouteBased.
- BGP: Enabled.
- Azure VPN ASN: 65515.
- Shared on-premises ASN: 65010.
- Public IP addresses: Two.

## VPN Connection Module Implementation

### Design and Configuration Baseline

The VPN Connection module will be invoked twice from the root
Terraform configuration:

- HQ VPN Connection: Azure VPN Gateway ↔ HQ Local Network Gateway.
- Local Site VPN Connection: Azure VPN Gateway ↔ Local Site
  Local Network Gateway.

Each VPN connection will establish two IPsec tunnels because
the Azure VPN Gateway operates in active-active mode.

The resulting architecture consists of:

- 1 Azure VPN Gateway with two active instances.
- 2 Azure public IP addresses.
- 2 Local Network Gateways.
- 2 VPN Connection resources.
- 4 IPsec tunnels.
- 4 eBGP peering sessions.

All IPsec tunnels terminate directly on the Azure VPN Gateway
and their respective on-premises FortiGate firewalls.

The Local Network Gateways serve as configuration containers
for the remote VPN endpoint details and do not terminate
tunnels or forward traffic.

## ExpressRoute Connectivity Implementation

### 1. Implementation objective

Implement redundant Azure ExpressRoute connectivity between the on-premises HQ and Azure Hub VNet using Azure Private Peering and BGP.

ExpressRoute serves as the primary connectivity path, while site-to-site IPsec VPN provides secondary connectivity.

### 2. Implementation commands

**Technology:** PowerShell / VS Code / Terraform HCL  
**Execution location:** Repository root.

#### ExpressRoute Circuit

```powershell
# Open the ExpressRoute Circuit variables file.
code terraform/modules/expressroute-circuit/variables.tf

# Open the ExpressRoute Circuit resource configuration file.
code terraform/modules/expressroute-circuit/main.tf

# Open the ExpressRoute Circuit outputs file.
code terraform/modules/expressroute-circuit/outputs.tf
```

#### ExpressRoute Peering

```powershell
# Open the ExpressRoute Peering variables file.
code terraform/modules/expressroute-peering/variables.tf

# Open the ExpressRoute Peering resource configuration file.
code terraform/modules/expressroute-peering/main.tf

# Open the ExpressRoute Peering outputs file.
code terraform/modules/expressroute-peering/outputs.tf
```

#### ExpressRoute Gateway

```powershell
# Open the ExpressRoute Gateway variables file.
code terraform/modules/expressroute-gateway/variables.tf

# Open the ExpressRoute Gateway resource configuration file.
code terraform/modules/expressroute-gateway/main.tf

# Open the ExpressRoute Gateway outputs file.
code terraform/modules/expressroute-gateway/outputs.tf
```

#### ExpressRoute Connection

```powershell
# Open the ExpressRoute Connection variables file.
code terraform/modules/expressroute-connection/variables.tf

# Open the ExpressRoute Connection resource configuration file.
code terraform/modules/expressroute-connection/main.tf

# Open the ExpressRoute Connection outputs file.
code terraform/modules/expressroute-connection/outputs.tf
```

### 3. Terraform module responsibilities

| Module | Azure resource | Responsibility |
|---|---|---|
| expressroute-circuit | azurerm_express_route_circuit | Defines the ExpressRoute circuit and generates the service key. |
| expressroute-peering | azurerm_express_route_circuit_peering | Defines Azure Private Peering and redundant BGP peering parameters. |
| expressroute-gateway | azurerm_virtual_network_gateway | Provides ExpressRoute connectivity into the Azure Hub VNet. |
| expressroute-connection | azurerm_virtual_network_gateway_connection | Connects the ExpressRoute Gateway to the ExpressRoute Circuit. |

### 4. ExpressRoute configuration baseline

| Parameter | Configuration |
|---|---|
| Number of ExpressRoute circuits | 1 |
| Connected on-premises site | HQ |
| Bandwidth | 1 Gbps |
| SKU tier | Standard |
| Billing model | MeteredData |
| Peering type | Azure Private Peering |
| Connectivity preference | Primary |
| Backup connectivity | Site-to-site VPN |
| Service provider | To be supplied |
| Physical peering location | To be supplied |

### 5. ExpressRoute BGP peering configuration

| Parameter | Configuration |
|---|---|
| On-premises ASN | 65010 |
| Microsoft ASN | 12076 |
| Primary peering subnet | 192.168.250.0/30 |
| Primary HQ BGP peer IP | 192.168.250.1 |
| Primary Microsoft BGP peer IP | 192.168.250.2 |
| Secondary peering subnet | 192.168.250.4/30 |
| Secondary HQ BGP peer IP | 192.168.250.5 |
| Secondary Microsoft BGP peer IP | 192.168.250.6 |
| VLAN ID | 200 (proposed) |
| BGP session type | eBGP |
| Number of BGP sessions | 2 |

The primary and secondary BGP sessions provide redundancy across the Microsoft Enterprise Edge (MSEE) routers.

The proposed VLAN ID and peering parameters must be coordinated with the connectivity provider.

### 6. ExpressRoute Gateway configuration

| Parameter | Configuration |
|---|---|
| Gateway type | ExpressRoute |
| Gateway SKU | ErGw1AZ |
| Azure region | UK South |
| Hub VNet | 10.10.0.0/16 |
| GatewaySubnet | 10.10.0.0/26 |
| Availability zone support | Yes |
| Coexisting VPN Gateway | VpnGw1AZ |
| Connectivity role | Primary |

The ExpressRoute Gateway and active-active VPN Gateway coexist within the same GatewaySubnet.

### 7. ExpressRoute Connection configuration

| Parameter | Configuration |
|---|---|
| Connection type | ExpressRoute |
| Local endpoint | Azure ExpressRoute Gateway |
| Circuit reference | ExpressRoute Circuit resource ID |
| Routing weight | 0 |
| Local Network Gateway required | No |
| IPsec pre-shared key required | No |

The routing weight remains at its default value because the architecture contains a single ExpressRoute circuit. It does not determine ExpressRoute preference over VPN.

### 8. BGP route advertisements

| Advertising device | Network prefixes |
|---|---|
| Azure | 10.10.0.0/16, 10.11.0.0/16 |
| HQ over ExpressRoute | 10.100.0.0/16, 10.200.0.0/16 |
| HQ over VPN | 10.100.0.0/16 |
| Local Site over VPN | 10.200.0.0/16 |

The HQ advertises the Local Site network over ExpressRoute while the corresponding route is available through the DCI/iBGP connection.

### 9. Routing preference and failover

| Connectivity path | On-premises BGP local preference |
|---|---|
| ExpressRoute | 200 |
| Direct site-to-site VPN | 100 |
| Remote-site VPN through iBGP | 90 |

Under normal operating conditions, both on-premises sites use ExpressRoute for Azure connectivity.

If ExpressRoute becomes unavailable, each site uses its respective site-to-site VPN connection.

If the entire HQ becomes unavailable, the Local Site maintains Azure connectivity through its independent VPN connection.

Upon ExpressRoute recovery, BGP routing preference restores the primary connectivity path.

On the Azure side, ExpressRoute routes are normally preferred over VPN routes for identical prefixes. The complete routing behaviour must be verified during failover testing.

### 10. Provider provisioning requirements

Creating the ExpressRoute Circuit resource generates a service key.

The service key must be securely supplied to the selected connectivity provider to provision the circuit.

Operational ExpressRoute connectivity requires:

- A confirmed ExpressRoute connectivity provider.
- A supported physical peering location.
- Provider provisioning of the circuit.
- Operational primary and secondary Azure Private Peering sessions.
- An established connection between the ExpressRoute Gateway and circuit.
- Corresponding on-premises BGP and routing configuration.

Provider provisioning may require coordination between Terraform deployment stages.

### 11. Security considerations

- ExpressRoute service keys are marked as sensitive Terraform outputs.
- Service keys must not be exposed in GitHub documentation.
- Terraform state must be securely protected.
- ExpressRoute provides private connectivity but does not inherently encrypt traffic.
- BGP prefix filtering and route maps will control route advertisements and routing preferences.

### 12. Implementation status

All four ExpressRoute Terraform modules have been configured.

Root Terraform integration, consolidated validation, provider provisioning, infrastructure deployment and operational connectivity testing remain pending.

No successful ExpressRoute connectivity or failover testing is claimed at this stage.

## Centralised Monitoring and Diagnostic Architecture

### 1. Objective

Implement centralised monitoring and security logging across the Azure enterprise hybrid connectivity infrastructure using Azure Monitor Diagnostic Settings and a dedicated Log Analytics workspace.

The solution provides visibility into hybrid connectivity, routing, firewall activity, administrative access and security events.

### 2. Implementation Command

**Technology:** PowerShell / VS Code  
**Execution location:** Repository root.

```powershell
# Open the diagnostic settings module variables file.
code terraform/modules/diagnostic-settings/variables.tf
```

### 3. Diagnostic Settings Module Parameters

| Parameter | Purpose | Default |
|---|---|---|
| name | Name of the diagnostic setting | Required |
| target_resource_id | Resource ID of the monitored Azure resource | Required |
| log_analytics_workspace_id | Resource ID of the destination workspace | Required |
| log_categories | Resource log categories to collect | Empty set |
| metric_categories | Resource metric categories to collect | Empty set |
| log_analytics_destination_type | Log Analytics destination table type | Dedicated |

The module is designed to be reusable across supported Azure resources, eliminating the need to create separate diagnostic settings modules for each resource type.

### 4. Resource Monitoring Baseline

| Azure resource | Monitoring objective |
|---|---|
| Azure Firewall | Network rules, application rules, NAT and threat intelligence events |
| Azure VPN Gateway | Tunnel connectivity, IKE negotiation, BGP routing and VPN diagnostics |
| ExpressRoute Gateway | Gateway connectivity, routing and performance |
| ExpressRoute Circuit | BGP availability, circuit availability and performance |
| Azure Key Vault | Audit events, authentication and secret access requests |
| Azure Bastion | Administrative session audit logs |

### 5. Centralised Diagnostic Architecture

```text
Azure Firewall          ──────┐
                              │
Azure VPN Gateway       ──────┤
                              │
ExpressRoute Gateway    ──────┤
                              ├── Azure Diagnostic Settings
ExpressRoute Circuit    ──────┤              │
                              │              ▼
Azure Key Vault         ──────┤      Log Analytics Workspace
                              │
Azure Bastion           ──────┘
```

Each supported Azure resource will have its own diagnostic setting associated with the central Log Analytics workspace.

### 6. Log Analytics Security Baseline

| Security control | Configuration |
|---|---|
| Workspace SKU | PerGB2018 |
| Log retention | 90 days |
| Authentication | Microsoft Entra ID |
| Authorisation | Azure RBAC |
| Local shared-key authentication | Disabled |
| Public ingestion endpoints | Enabled |
| Public query endpoints | Enabled |
| Destination table preference | Resource-specific tables where supported |

### 7. Operational Benefits

- Centralised visibility across hybrid network infrastructure.
- Improved troubleshooting of ExpressRoute and VPN connectivity.
- Investigation of BGP routing and failover events.
- Visibility into Azure Firewall traffic inspection and security decisions.
- Monitoring of Key Vault access and administrative activities.
- Correlation of network and security events using Kusto Query Language (KQL).
- Historical log retention for incident investigation and operational analysis.

### 8. Design Considerations

Azure resources support different diagnostic log categories, metric categories and destination table types.

Supported categories must be established for each resource before configuring its diagnostic settings.

The Dedicated destination type will be used where supported. Other supported destination configurations will be selected where necessary.

Public Log Analytics ingestion and query endpoints are enabled to maintain architectural simplicity without introducing Azure Monitor Private Link Scope (AMPLS).

Guest operating system monitoring through Azure Monitor Agent and Data Collection Rules is not currently included in the deployment scope.

### 9. Implementation Status

- Log Analytics module: Code completed.
- Diagnostic Settings variables: Code completed.
- Diagnostic Settings resource configuration: Pending.
- Diagnostic Settings outputs: Pending.
- Resource-specific diagnostic associations: Pending root integration.
- Supported diagnostic category validation: Pending.
- KQL queries and operational testing: Pending.
- End-to-end log ingestion verification: Pending.

All diagnostic configuration and operational verification will be performed as part of the consolidated implementation and validation process.

No successful deployment, log ingestion or monitoring test is claimed at this stage.
**Deployment restriction:** No Azure infrastructure deployment is performed during configuration development. The complete Terraform configuration must be assembled, formatted, validated and reviewed before deployment.