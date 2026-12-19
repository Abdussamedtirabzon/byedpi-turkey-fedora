#!/usr/bin/env bash
# Tünel açılmadan önce: bayat kuralları temizle, gerçek ağ rotası ve çalışan DNS (dnscrypt-proxy) hazır olsun.
# byedpictl ağ geçidini başlangıçta bir kez okuyup sabitlediği için eski ağdan kalan kurallar temizlenmeli.
while ip rule del pref 28000 2>/dev/null; do :; done
ip route flush table 110 2>/dev/null
ip route del default dev byedpi-tun 2>/dev/null
sleep 1

for _ in $(seq 1 60); do
  ip -4 route show default | grep -v byedpi-tun | grep -q . && break
  sleep 1
done
for _ in $(seq 1 45); do
  getent ahostsv4 cloudflare.com >/dev/null 2>&1 && exit 0
  sleep 1
done
exit 0   # DNS gelmediyse de tüneli yine başlat
