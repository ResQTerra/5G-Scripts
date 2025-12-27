#!/bin/bash
echo "[*] Interface:"
ip a show wwan0 || echo "wwan0 not present"

echo
echo "[*] Packet service:"
sudo qmicli -d /dev/cdc-wdm1 --device-open-proxy \
  --wds-get-packet-service-status
