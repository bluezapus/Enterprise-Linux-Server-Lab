## GARUDA-core – Core Service Server

GARUDA-core is the server responsible for running core infrastructure services within the **Enterprise Linux Server Lab** project.

This server provides internal network services for both application servers and client systems.

---
## Server Information
- Hostname : GARUDA-core
- OS : Debian GNU/Linux

|Parameter|Value|
|---|---|
|Interface|`ens33`|
|IP Address|`10.10.10.10/24`|
|Gateway|`10.10.10.1`|
|DNS Server|`10.10.10.10`|

The server operates within the **server network** `10.10.10.0/24`.
### Configuration Files
- `/etc/network/interfaces`
---
## 1. DHCP Server
### Function
The DHCP Server is used to automatically assign IP addresses to clients within the `192.168.100.0/24` network.

DHCP requests from clients are forwarded through a **DHCP Relay** configured on the **GARUDA-rtr** server.
### Configuration
- Client subnet: `192.168.100.0/24`
- IP address range: `192.168.100.100 – 192.168.100.200`
- Gateway: `192.168.100.1`
- DNS Server: `10.10.10.10`
- Internal domain: `garuda.local`
### Related Configuration Files
- `/etc/dhcp/dhcpd.conf`
- `/etc/default/isc-dhcp-server`
---
## 2. DNS Server
### Function
The DNS Server provides name resolution services for the internal network using the `garuda.local` domain.

This DNS service is used by all servers and clients within the lab environment.
### Configuration
- Internal domain: `garuda.local`
- DNS Server IP: `10.10.10.10`
- Type: Internal DNS (non-public)
### Internal DNS Records

|Hostname|IP Address|Description|
|---|---|---|
|`garuda.local`|`10.10.10.10`|Core Service Server|
|`www.garuda.local`|`10.10.10.21`|Web Server|
|`mail.garuda.local`|`10.10.10.22`|Mail Server|

These DNS records simplify access to internal services without requiring direct IP address usage.
### Related Configuration Files
- `/etc/bind/named.conf.default.zones`
- `/etc/bind/db.garuda.local`
- `/etc/bind/db.10.10.10`
- `/etc/resolv.conf`
### DNS Resolver Configuration
GARUDA-core uses the internal DNS server (`10.10.10.10`) as its primary resolver.

Resolver configuration is managed through the network system and results in DNS entries pointing to the internal DNS server.
Example `resolv.conf` configuration:

`nameserver 10.10.10.10 search garuda.local`

---
## 3. File Server (Samba)
### Function
The File Server provides internal file-sharing services using the SMB protocol.
### Configuration
- Workgroup: `GARUDA`
- Mode: Standalone Server
- Authentication: User-based
- Primary share: `DATA`
### Related Configuration Files
- `/etc/samba/smb.conf`
---
## 4. NTP Server (Chrony)
### Function
Chrony is used as a **Network Time Protocol (NTP) Server** to synchronize time across all servers and clients within the **Enterprise Linux Server Lab** environment.

Chrony serves time synchronization requests from the following networks:
- `10.10.10.0/24` (server network)
- `192.168.100.0/24` (client network)
### Configuration
- NTP Server: **GARUDA-core**
    
- IP Address: **10.10.10.10**
- Interface: **ens33**
- Upstream NTP Pool: `2.debian.pool.ntp.org`
- Mode: **Local NTP Server (fallback)**
- 
The `local stratum 10` configuration ensures that:
- the server continues to provide time synchronization
- even if the upstream NTP source becomes unavailable
### Related Configuration Files
- `/etc/chrony/chrony.conf`
---
## General Notes
- All configurations are the result of real-world implementation  within a lab environment
- Configuration files have been sanitized
- No passwords, secrets, or sensitive data are included