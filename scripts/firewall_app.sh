#!/bin/bash

INET_IF="ens33"
SERVER_IF="ens34"
CLIENT_IF="ens37"

CLIENT_NET="192.168.100.0/24"
SERVER_NET="10.10.10.0/24"

CORE_DNS="10.10.10.10"
APP_SERVER="10.10.10.20"
WEB_SERVER="10.10.10.21"

# DNS (Client -> Core)
iptables -A FORWARD -s $CLIENT_NET -d $CORE_DNS -p udp --dport 53 -j ACCEPT
iptables -A FORWARD -s $CLIENT_NET -d $CORE_DNS -p tcp --dport 53 -j ACCEPT

# Web Server (HTTP/HTTPS)
iptables -A FORWARD -s $CLIENT_NET -d $WEB_SERVER -p tcp \
--dport 80  -m state --state NEW,ESTABLISHED -j ACCEPT

iptables -A FORWARD -s $CLIENT_NET -d $WEB_SERVER -p tcp \
--dport 443 -m state --state NEW,ESTABLISHED -j ACCEPT

# FTP Server (GARUDA-app)
iptables -A FORWARD -s $CLIENT_NET -d $APP_SERVER -p tcp --dport 21 -j ACCEPT
iptables -A FORWARD -s $CLIENT_NET -d $APP_SERVER -p tcp --dport 30000:30010 -j ACCEPT

# SSH (Client -> GARUDA-app)
iptables -A FORWARD -s $CLIENT_NET -d $APP_SERVER -p tcp --dport 22 -j ACCEPT

# OPTIONAL: Reverse Web on Router
#iptables -A INPUT -p tcp -s $APP_SERVER --dport 80 -j ACCEPT
#iptables -A INPUT -p tcp --dport 80 -j DROP
