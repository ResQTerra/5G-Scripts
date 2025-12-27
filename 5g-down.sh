#!/bin/bash

DEV="/dev/cdc-wdm1"
IFACE="wwan0"

echo "[-] Stopping DHCP..."
sudo pkill udhcpc 2>/dev/null || true

echo "[-] Bringing interface down..."
sudo ip link set "$IFACE" down 2>/dev/null || true

echo "[-] Stopping data session (best effort)..."
sudo qmicli -d "$DEV" --device-open-proxy \
  --wds-stop-network=disable-autoconnect \
  2>/dev/null || true

echo "[✓] LTE is DOWN (clean)"
