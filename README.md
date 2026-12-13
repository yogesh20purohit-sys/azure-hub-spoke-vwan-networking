# Azure Hub-and-Spoke & Virtual WAN Networking

[![Azure Networking](https://img.shields.io/badge/Azure-Hub%20%26%20Spoke%20%7C%20vWAN-0078D4?logo=microsoftazure&logoColor=white)](./terraform/main.tf)
[![Azure Firewall](https://img.shields.io/badge/Security-Azure%20Firewall%20Premium-D32F2F)](./terraform/modules/hub-firewall/main.tf)
[![Hybrid](https://img.shields.io/badge/Hybrid-ExpressRoute%20%2B%20S2S%20VPN-00C853)](./docs/hybrid-connectivity-expressroute-vpn.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)

Enterprise **Azure Hub-and-Spoke & Virtual WAN Networking Blueprint** implemented in **Terraform** and **Bicep**, covering Azure Firewall Premium inspection, NSG & UDR forced tunneling, Private Endpoints with Private DNS Zones & DNS Private Resolver, ExpressRoute + Site-to-Site VPN hybrid connectivity, and Network Watcher diagnostic scripts.

---

## Enterprise Hybrid Network Topology

```mermaid
graph TD
    OnPrem["On-Premises Data Center"] --> ER["ExpressRoute Circuit (Primary BGP)"]
    OnPrem --> VPN["Site-to-Site IPsec VPN (Failover)"]
    ER --> HubVNet["Hub VNet / Virtual WAN Hub (10.0.0.0/16)"]
    VPN --> HubVNet
    HubVNet --> AzFW["Azure Firewall Premium (IDPS + TLS Inspection)"]
    HubVNet --> DNSRes["Azure DNS Private Resolver"]
    AzFW --> SpokeProd["Prod Spoke VNet (10.30.0.0/16)"]
    AzFW --> SpokeUAT["UAT Spoke VNet (10.20.0.0/16)"]
    SpokeProd --> PE["Private Endpoints (Key Vault / SQL / Storage)"]
    DNSRes --> PrivDNS["Private DNS Zones (privatelink.*)"]
```

---

## Repository Structure

```text
azure-hub-spoke-vwan-networking/
├── bicep/
│   └── hub-spoke.bicep
├── docs/
│   └── hybrid-connectivity-expressroute-vpn.md
├── scripts/
│   ├── Capture-NetworkDiagnostics.ps1
│   └── Test-HybridConnectivity.ps1
├── terraform/
│   ├── modules/
│   │   ├── hub-firewall/
│   │   │   └── main.tf
│   │   ├── private-dns-endpoints/
│   │   │   └── main.tf
│   │   └── vwan-hub/
│   │       └── main.tf
│   ├── main.tf
│   └── terraform.tfvars.example
├── .gitignore
├── LICENSE
└── README.md
```

---

## Quick Start

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan -out=tfplan
```

```powershell
# Run Network Watcher hybrid connectivity verification & next-hop checks
.\scripts\Test-HybridConnectivity.ps1 -ResourceGroup "rg-spoke-prod-centralindia" -VmName "vm-app-01" -DestinationIp "192.168.10.25" -DestinationPort 1433
```
