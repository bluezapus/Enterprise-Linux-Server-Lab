#!/bin/bash

INET_IF="ens33"
SERVER_IF="ens34"
CLIENT_IF="ens37"

CLIENT_NET="192.168.100.0/24"
CORE_SERVER="10.10.10.10"

# Client -> GARUDA-core (NTP request)
iptables -A FORWARD -s $CLIENT_NET -d $CORE_SERVER -p udp --dport 123 -j ACCEPT

# GARUDA-core -> Client (NTP response)
iptables -A FORWARD -s $CORE_SERVER -d $CLIENT_NET -p udp --sport 123 -j ACCEPT

# Samba (SMB over TCP 445)
# Client -> GARUDA-core
iptables -A FORWARD -s $CLIENT_NET -d $CORE_SERVER -p tcp --dport 445 -j ACCEPT

# GARUDA-core -> Client
iptables -A FORWARD -s $CORE_SERVER -d $CLIENT_NET -p tcp --sport 445 -j ACCEPT

# OPTIONAL: Full NetBIOS Support
#iptables -A FORWARD -s $CLIENT_NET -d $CORE_SERVER -p tcp --dport 139 -j ACCEPT

# NetBIOS Name Service & Datagram
#iptables -A FORWARD -s $CLIENT_NET -d $CORE_SERVER -p udp --dport 137:138 -j ACCEPT
