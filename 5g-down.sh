#!/bin/bash
set -e

DEV="/dev/cdc-wdm1"
IFACE="wwan0"

echo "[-] Stopping DHCP..."
sudo pkill udhcpc || true

echo "[-] Stopping QMI data session..."
sudo qmicli -d "$DEV" --device-open-proxy --wds-stop-network=disable-autoconnect

echo "[-] Bringing interface down..."
sudo ip link set "$IFACE" down

echo "[✓] LTE is DOWN"
