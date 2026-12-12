#!/bin/sh
set -e

# Create the TUN device for DNN internet, only if it isn't there yet
if ! ip link show ogstun >/dev/null 2>&1; then
    ip tuntap add name ogstun mode tun
fi
ip addr replace 10.45.0.1/16 dev ogstun
ip link set ogstun up

# Find the N6 interface by its address, not by its name
N6_IF=$(ip -o -4 addr show | awk '$4 ~ /^10\.10\.7\.8\//{print $2}')

# Replace Docker's default route (through n3) with the N6 gateway
ip route del default 2>/dev/null || true
ip route add default via 10.10.7.1 dev "$N6_IF"

# NAT the UE pool when it leaves through N6
iptables -t nat -A POSTROUTING -s 10.45.0.0/16 -o "$N6_IF" -j MASQUERADE

# Hand over to the UPF daemon
exec "$@"
