#!/bin/bash
set -e

APN="jionet"
DEV="/dev/cdc-wdm1"
IFACE="wwan0"

echo "[+] Starting 5G/LTE data session..."

# Start data session (background, keep CID alive)
qmicli -d "$DEV" --device-open-proxy \
  --wds-start-network="apn=${APN},ip-type=4" \
  --client-no-release-cid &

QMI_PID=$!
sleep 5

echo "[+] Bringing up interface..."
sudo ip link set "$IFACE" up

echo "[+] Requesting IP via DHCP..."
sudo udhcpc -i "$IFACE"

echo "[+] Done. Interface status:"
ip a show "$IFACE"
ip route | grep "$IFACE"

echo "[✓] LTE is UP"
