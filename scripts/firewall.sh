#!/bin/bash

INET_IF="ens33"
SERVER_IF="ens34"
CLIENT_IF="ens37"

iptables -F
iptables -t nat -F
iptables -X

# Default policy
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Allow loopback
iptables -A INPUT -i lo -j ACCEPT

# Allow established connections
iptables -A INPUT -m state --state RELATED,ESTABLISHED -j ACCEPT
iptables -A FORWARD -m state --state RELATED,ESTABLISHED -j ACCEPT

# NAT
iptables -t nat -A POSTROUTING -o $INET_IF -j MASQUERADE

# Forwarding
iptables -A FORWARD -i $CLIENT_IF -o $INET_IF -j ACCEPT
iptables -A FORWARD -i $SERVER_IF -o $INET_IF -j ACCEPT

# DHCP Relay
iptables -A INPUT -i $CLIENT_IF -p udp --dport 67:68 -j ACCEPT
iptables -A INPUT -i $SERVER_IF -p udp --sport 67:68 -j ACCEPT
iptables -A FORWARD -i $CLIENT_IF -o $SERVER_IF -p udp --dport 67:68 -j ACCEPT
iptables -A FORWARD -i $SERVER_IF -o $CLIENT_IF -p udp --sport 67:68 -j ACCEPT
