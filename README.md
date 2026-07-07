# openstack-k8s
Deploy and manage OpenStack on Kubernetes using Talos Linux

1. Install Tools

./install-tools/tools.sh

2. Clone source code genstack

git clone --recurse-submodules -j4 https://github.com/rackerlabs/genestack /opt/genestack

Basic Setup

sudo -E /opt/genestack/bootstrap.sh

The ansible inventory is expected at /etc/genestack/inventory

3. Install Cluster K8s with talos

Manifest in folder talos-k8s

4. Install kube-ovn cni

Label all controllers as Kube-OVN control plane nodes

kubectl label node -l beta.kubernetes.io/os=linux kubernetes.io/os=linux
kubectl label node -l node-role.kubernetes.io/control-plane kube-ovn/role=master
kubectl label node -l ovn.kubernetes.io/ovs_dp_type!=userspace ovn.kubernetes.io/ovs_dp_type=kernel

vi /etc/genestack/helm-configs/kube-ovn/kube-ovn-helm-overrides.yaml (with content in helm-values/kube-ovn/kube-ovn-helm-overrides.yaml)

Run the Kube-OVN deployment Script 

/opt/genestack/bin/install-kube-ovn.sh

5. Label all of the nodes in the environment : https://docs.rackspacecloud.com/k8s-labels/

6. 