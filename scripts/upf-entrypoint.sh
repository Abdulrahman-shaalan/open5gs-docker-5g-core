#!/bin/bash
# Prepare the TUN interface (ogstun) for UE traffic, then start the UPF
set -e
if ! ip link show ogstun >/dev/null 2>&1; then
  ip tuntap add name ogstun mode tun
fi
ip addr add 10.45.0.1/16 dev ogstun 2>/dev/null || true
ip link set ogstun up
# NAT so UEs (10.45.0.0/16) can reach the Internet
iptables -t nat -C POSTROUTING -s 10.45.0.0/16 ! -o ogstun -j MASQUERADE 2>/dev/null \
  || iptables -t nat -A POSTROUTING -s 10.45.0.0/16 ! -o ogstun -j MASQUERADE
exec open5gs-upfd -c /etc/open5gs/custom/upf.yaml
