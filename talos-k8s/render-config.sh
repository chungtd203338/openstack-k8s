#!/usr/bin/env bash

export CLUSTER_NAME=k8s-openstack
export CP_IP=10.10.99.119
export WORKER_IP=10.10.99.156

talosctl gen config ${CLUSTER_NAME} https://${CP_IP}:6443 \
  --output-dir . \
  --config-patch @cluster-patch.yaml \
  --kubernetes-version v1.35.0

talosctl machineconfig patch controlplane.yaml \
  --patch @static-ip-master.yaml \
  --output controlplane-static.yaml

talosctl machineconfig patch worker.yaml \
  --patch @static-ip-worker.yaml \
  --output worker-static.yaml

talosctl apply-config \
  --insecure \
  --nodes ${CP_IP} \
  --file controlplane-static.yaml

talosctl apply-config \
  --insecure \
  --nodes ${WORKER_IP} \
  --file worker-static.yaml

export TALOSCONFIG=~chung/openstack-k8s/talos-k8s/talosconfig

talosctl bootstrap --nodes ${CP_IP} --endpoints ${CP_IP}
talosctl kubeconfig --nodes ${CP_IP} --endpoints ${CP_IP} --force
