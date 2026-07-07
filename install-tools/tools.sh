#!/usr/bin/env bash

set -euo pipefail

# =============================================================================
# Versions
# =============================================================================
KUBECTL_VERSION="v1.36.2"
HELM_VERSION="v3.19.0"
TALOSCTL_VERSION="v1.13.5"

# =============================================================================
# Install dependencies
# =============================================================================
sudo apt update

sudo apt install -y \
    curl \
    wget \
    git \
    jq \
    vim

# =============================================================================
# Install kubectl
# =============================================================================
curl -fsSLo kubectl \
    "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"

chmod +x kubectl
sudo install -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl

# =============================================================================
# Install Helm
# =============================================================================
curl -fsSL \
    "https://get.helm.sh/helm-${HELM_VERSION}-linux-amd64.tar.gz" \
    -o helm.tar.gz

tar -xzf helm.tar.gz

sudo install -m 0755 linux-amd64/helm /usr/local/bin/helm

rm -rf linux-amd64 helm.tar.gz

# =============================================================================
# Install talosctl
# =============================================================================
curl -fsSLo talosctl \
    "https://github.com/siderolabs/talos/releases/download/${TALOSCTL_VERSION}/talosctl-linux-amd64"

chmod +x talosctl

sudo install -m 0755 talosctl /usr/local/bin/talosctl

rm talosctl

# =============================================================================
# Verify
# =============================================================================
kubectl version --client
helm version
talosctl version