#!/bin/sh
set -x

systemctl stop k3s || true

for service in kubelet containerd; do
    systemctl stop "$service" || true
    killall "$service" || true
done

killall -9 \
    kube-apiserver \
    kube-controller-manager \
    kube-scheduler \
    kube-proxy \
    etcd \
    containerd \
    containerd-shim \
    flanneld \
    k3s \
    k3s-agent \
    pause \
    coredns \
    runc \
    || true
