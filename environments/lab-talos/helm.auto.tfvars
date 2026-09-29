kubeconfig_path = "~/.kube/config"


helm_cilium = {
  cilium = {
    namespace        = "kube-system"
    create_namespace = false
    chart            = "cilium"
    repository       = "oci://quay.io/cilium/charts"
    version          = "1.20.2"
    values_files     = ["helm-values/cilium-values.yaml"]
    timeout          = 600
    atomic           = true
    wait             = true
    skip_crds        = false
    cleanup_on_fail  = true
  },
  tetragon = {
    namespace        = "kube-system"
    create_namespace = false
    chart            = "tetragon"
    repository       = "https://helm.cilium.io"
    version          = "1.7.1"
    values_files     = ["helm-values/tetragon-values.yaml"]
    timeout          = 600
    atomic           = true
    wait             = true
    skip_crds        = false
    cleanup_on_fail  = true
  }
}

helm_releases = {
  argocd = {
    namespace        = "argocd"
    create_namespace = true
    chart            = "argo-cd"
    repository       = "oci://ghcr.io/argoproj/argo-helm"
    version          = "10.9.2"
    values_files     = ["helm-values/argo-values.yaml"]
    timeout          = 600
    atomic           = true
    wait             = true
    skip_crds        = false
    cleanup_on_fail  = true
  }
}