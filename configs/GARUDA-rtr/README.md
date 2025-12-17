# GARUDA-rtr – Router & Network Gateway

GARUDA-rtr functions as the **primary router and network gateway**  
within the **Enterprise Linux Server Lab** project.

This server is responsible for:
- Connecting internal networks to the Internet
- Performing routing between subnets
- Enforcing network security policies
- Providing supporting connectivity services
---
## Server Information
- Hostname : GARUDA-rtr
- OS : Debian GNU/Linux
- Interfaces:
    - ens33 : Internet (DHCP Client)
    - ens34 : Internal Server Network
    - ens37 : Client Network
## Network Scheme

|Interface|Function|IP Address|
|---|---|---|
|ens33|Internet|DHCP|
|ens34|Server Network|10.10.10.1/24|
|ens37|Client Network|192.168.100.1/24|

### Configuration Files
- `/etc/network/interfaces`
---
## 1. Firewall & NAT (iptables)
### Function
GARUDA-rtr uses **iptables** to:
- Connect internal servers and client networks to the Internet
- Control traffic flow between servers, clients, and the Internet
- Support DHCP Relay and NAT services
### NAT / Internet Bridge
- All outbound Internet traffic is routed through interface `ens33` using NAT (MASQUERADE)
- NAT enables internal servers and clients to access the Internet without requiring public IP addresses
### Inter-Subnet Forwarding
- Server Network (`ens34`) ↔ Internet (`ens33`)
- Client Network (`ens37`) ↔ Internet (`ens33`)
- DHCP Relay traffic is forwarded between `ens37` and `ens34`
### DHCP Traffic Handling

- The firewall allows DHCP packets from both client (`ens37`) and server (`ens34`) networks
- Supports DHCP relay traffic between clients and the DHCP server
### Related Configuration Files
- `/proc/sys/net/ipv4/ip_forward`
- `/etc/sysctl.conf`
- `/etc/iptables/rules.v4`
### Notes
- Firewall and NAT configurations are **direct dumps from the lab environment**, using private subnets (`10.10.10.0/24`, `192.168.100.0/24`) and internal interfaces
- No credentials or sensitive public IP information are included
- All rules are designed for **Enterprise Linux Server Lab demonstration purposes**
---
## 2. DHCP Relay
### Function
DHCP Relay is used to forward DHCP requests from the client network to the DHCP Server running on **GARUDA-core**.
### Configuration
- GARUDA-rtr receives DHCP requests from clients via interface `ens37`  and forwards them to the DHCP server
- Target DHCP Server: `10.10.10.10` (GARUDA-core)
- Assigned IP addresses follow the predefined range within subnet `192.168.100.0/24`
### Related Configuration Files
- `/etc/default/isc-dhcp-relay`
---
## 3. Proxy Server
### Function
The Proxy Server acts as an intermediary for Internet access  
for clients within the internal network.
This service provides:
- Outbound access control
- Content caching for bandwidth efficiency
- Basic traffic monitoring on the client network
### Configuration
- Proxy Type: **Forward Proxy**
- Service: **Squid**
- Service Interface: `ens37`
- Client Network: `192.168.100.0/24`
- Service Port: `3128`
- Access Scope: Internal network only
The proxy server accepts requests exclusively from the client network  
and is not exposed to the public Internet.
### Usage Scope
- Client Network (`192.168.100.0/24`)
- Used for lab purposes and enterprise network simulation
### Related Configuration Files
- `/etc/squid/squid.conf`
- `/etc/squid/url`
---
## General Notes
- All configurations are the result of real-world implementation  within a lab environment
- Configuration files have been sanitized
- No passwords, secrets, or sensitive data are included