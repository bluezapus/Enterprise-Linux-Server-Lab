## GARUDA-app – Application Service Server

**GARUDA-app** is the application server within the **Enterprise Linux Server Lab** project.  
This server operates at the **application layer**, providing and managing application services accessed by clients as well as other internal services.

GARUDA-app is fully integrated with **GARUDA-core**, which provides core infrastructure services such as **Web Services, Mail Services, and Database services**.

---
## Server Information
- Hostname : GARUDA-app
- OS : Debian GNU/Linux

|Parameter|Value|
|---|---|
|Interface|`ens33`|
|IP Address|`10.10.10.20/24`|
|Gateway|`10.10.10.1`|
|DNS Server|`10.10.10.10`|

This server operates within the **server network** `10.10.10.0/24`.
### Configuration Files
- `/etc/network/interfaces`
---
## Service Architecture

GARUDA-app functions as a **logical application server**, managing and/or routing the following services:

|Service|IP Address|Description|
|---|---|---|
|Web Server|`10.10.10.21`|Reverse Web Server (Nginx + HTTPS)|
|Mail Server|`10.10.10.22`|Internal Mail Service|
|FTP Server|Local|Internal file transfer|
|SSH Server|Local|Remote administration|

---
## 1. Web Server (Reverse Web + Nginx + HTTPS)
### Function
The Web Server provides internal web services using a **reverse web architecture** powered by **Nginx**, with secure communication enabled via **HTTPS**.

Web services are accessed through internal domain names rather than direct IP addresses.
### Configuration
- Reverse proxy host: `10.10.10.20`
- Reverse domain: `app.garuda.local`
- Backend Web Server IP: `10.10.10.21`
- Web domain: `www.garuda.local`
- Reverse Proxy: **Nginx**
- Protocol: **HTTPS**
- DNS Resolver: `10.10.10.10`
### Related Configuration Files
- `/etc/nginx/sites-available/web.garuda.local`
- `/etc/nginx/sites-available/app.garuda.local`
---
## 2. Mail Server
### Function
The Mail Server provides internal email services for the `garuda.local` domain.

This service is used by internal servers and users within the lab environment.
### Configuration
- Mail Server IP: `10.10.10.22`
- Mail domain: `mail.garuda.local`
- DNS Server: `10.10.10.10`
- Type: Internal Mail Server
### Related Configuration Files
- `/etc/postfix/main.cf`
- `/etc/dovecot/conf.d/10-auth.conf`
- `/etc/dovecot/conf.d/10-mail.conf`
- `/etc/dovecot/conf.d/10-master.conf`
- `/etc/nginx/sites-available/mail.garuda.local`
---
## 3. FTP Server
### Function
The FTP Server provides internal file transfer services between servers and clients.
This service is used for file distribution, application data transfer, and other operational needs.
### Configuration
- Mode: Internal FTP Server
- Authentication: User-based
- Network access: Internal only
### Related Configuration Files
- `/etc/vsftpd.conf`
---
## 4. SSH Server
### Function
The SSH Server is used for remote server administration and management.

SSH serves as the primary access method for maintenance, configuration, and troubleshooting activities.
### Configuration
- Port: `22`
- Access scope: Internal network
- Authentication: User-based
### Related Configuration Files
- `/etc/ssh/sshd_config`
---
## General Notes
- All configurations are the result of real-world implementation within a lab environment
- Configuration files have been sanitized
- No passwords, secrets, or sensitive data are included