#!/bin/sh
set -x

if [ -x /usr/local/bin/k3s-killall.sh ]; then
    /usr/local/bin/k3s-killall.sh
fi

systemctl disable k3s
systemctl stop k3s
rm -f /etc/systemd/system/k3s.service
systemctl daemon-reload

rm -rf /etc/rancher/k3s
rm -rf /var/lib/rancher/k3s
rm -rf /var/lib/kubelet
rm -rf /etc/cni
rm -rf /opt/cni
rm -rf /run/flannel
rm -rf /run/k3s
rm -rf /var/lib/cni
rm -rf /var/lib/containerd
rm -rf /var/lib/kubelet
rm -rf /etc/rancher/k3s
rm -f /usr/local/bin/k3s
rm -f /usr/local/bin/k3s-uninstall.sh
rm -f /usr/local/bin/k3s-killall.sh
