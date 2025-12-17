#!/bin/bash

CLIENT_NET="192.168.100.0/24"
PROXY_PORT="3128"

iptables -t nat -A PREROUTING -s $CLIENT_NET -p tcp --dport 80 -j REDIRECT --to-port $PROXY_PORT
