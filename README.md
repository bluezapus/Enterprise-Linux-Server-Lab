# Enterprise Linux Server Lab

This project simulates a complete **Enterprise Linux Server infrastructure**, consisting of core services, application services, and a network gateway.  All services operate within a private network and are designed for **portfolio and demonstration purposes**.

---
![TOPOLOGY](diagrams/network-topology.png)
## Lab Objectives
- Understand enterprise-style Linux server deployment
- Implement core infrastructure services (DHCP, DNS, NTP, File Server)
- Deploy application-layer services (Web, Mail, FTP, SSH)
- Configure firewall, NAT, proxy, and DHCP relay on a dedicated router
- Produce clear documentation and proof-of-work via GitHub

---
## Architecture Overview
The lab consists of three primary nodes:
### 1. **GARUDA-rtr** – Router & Network Gateway
- Interfaces:
    - `ens33` → Internet (DHCP)
    - `ens34` → Server Network
    - `ens37` → Client Network
- Services
    - Firewall (iptables)
    - NAT   
    - DHCP Relay
    - Proxy Server (Squid)
### 2. **GARUDA-core** – Core Service Server
- IP Address: `10.10.10.10/24`
- Services:
    - DHCP Server
    - DNS Server (`garuda.local`)
    - NTP Server (Chrony)
    - File Server (Samba)
### 3. **GARUDA-app** – Application Server
- IP Address: `10.10.10.20/24`
- Services:
    - Web Server (Reverse Proxy + HTTPS)
    - Mail Server
    - FTP Server
    - SSH Server
### Communication Flow
- Clients obtain IP and DNS via GARUDA-rtr → GARUDA-core
- Servers and clients access the Internet via GARUDA-rtr (NAT)
- Internal services communicate over the server network (`10.10.10.0/24`)
- ---
## IP Addressing Scheme
### GARUDA-rtr
- `ens33`: DHCP (Internet)
- `ens34`: `10.10.10.1/24` (Server Network)
- `ens37`: `192.168.100.1/24` (Client Network)
### GARUDA-core
- IP: `10.10.10.10/24`
- Gateway: `10.10.10.1`
- DNS: `10.10.10.10`
### GARUDA-app
- IP: `10.10.10.20/24`
- Gateway: `10.10.10.1`
- DNS: `10.10.10.10`
- Backend services:
    - Web Server: `10.10.10.21`
    - Mail Server: `10.10.10.22`
---
# Enterprise Linux Server Lab – Service Overview

## GARUDA-rtr
- **Firewall (iptables)** → Mengatur trafik antara internet, server, dan client
- **NAT** → Menghubungkan jaringan internal ke internet
- **DHCP Relay** → Meneruskan permintaan DHCP dari client ke GARUDA-core
- **Proxy (Squid)** → Akses HTTP/HTTPS ke internet

## GARUDA-core
- **DHCP Server** → Memberikan IP dinamis untuk client
- **DNS Server** → Resolusi nama internal (`garuda.local`)
- **NTP Server** → Sinkronisasi waktu di seluruh lab
- **File Server (Samba)** → Berbagi file antar server dan client

## GARUDA-app
- **Web Server (Nginx + HTTPS)** → Melayani website internal
- **FTP Server** → File transfer untuk client/internal
- **SSH Server** → Remote management server
---
## Repository Structure
- **GARUDA-rtr**  
    Router, firewall, NAT, proxy, and DHCP relay configuration  
    → [`configs/GARUDA-rtr/README.md`](configs/GARUDA-rtr/README.md)
- **GARUDA-core**  
    Core infrastructure services  
    → [`configs/GARUDA-core/README.md`](configs/GARUDA-core/README.md)
- **GARUDA-app**  
    Application-layer services  
    → [`configs/GARUDA-app/README.md`](configs/GARUDA-app/README.md)
---
## Screenshots & Verification

Service verification and configuration test results are available in the  
[[screenshots]]

---
## Notes
- All configurations are based on a real-world lab implementation
- Configuration files have been **sanitized for public sharing**
- No credentials, secrets, or production data are included
- All services operate on **private IP ranges** and an internal domain
