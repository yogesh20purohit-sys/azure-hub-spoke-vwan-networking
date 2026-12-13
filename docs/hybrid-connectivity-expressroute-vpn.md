# Hybrid Connectivity: ExpressRoute + Site-to-Site VPN Architecture

## Design Standards
- **Primary Path:** Dual ExpressRoute circuits across diverse peering locations with active-active ExpressRoute Gateways (`ErGw2AZ` / `ErGw3AZ`).
- **Failover Path:** Active-Active Site-to-Site IPsec/IKEv2 VPN Gateway over Internet with BGP ASN isolation and higher AS-Path prepending on VPN routes.
- **DNS Resolution:** Azure DNS Private Resolver inbound endpoint (`10.0.3.4`) forwards on-premises queries to `privatelink.*` zones; outbound ruleset forwards corporate AD domains back to on-premises DNS.
- **East-West & North-South Inspection:** Spoke UDRs (`0.0.0.0/0 -> Azure Firewall`) inspect all internet egress and cross-spoke traffic.
