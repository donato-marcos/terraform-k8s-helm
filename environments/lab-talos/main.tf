resource "terraform_data" "apply_prerequisite_crds" {
  triggers_replace = {
    gateway_api_version         = "v1.6.2"
    prometheus_operator_version = "v0.94.0"
  }

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]

    command = <<-EOT
      set -euo pipefail
      export KUBECONFIG="${pathexpand(var.kubeconfig_path)}"

      echo "==> Aplicando Gateway API CRDs..."
      kubectl apply --server-side -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.6.2/standard-install.yaml

      echo "==> Aplicando Prometheus Operator CRDs (ServiceMonitor & PodMonitor)..."
      kubectl apply --server-side -f https://raw.githubusercontent.com/prometheus-operator/prometheus-operator/refs/tags/v0.94.0/example/prometheus-operator-crd/monitoring.coreos.com_servicemonitors.yaml
      kubectl apply --server-side -f https://raw.githubusercontent.com/prometheus-operator/prometheus-operator/refs/tags/v0.94.0/example/prometheus-operator-crd/monitoring.coreos.com_podmonitors.yaml

      echo "==> CRDs aplicados com sucesso!"
    EOT

  }
}

module "helm_cilium" {
  source   = "../../modules/helm_release"
  for_each = var.helm_cilium

  release_name         = each.key
  namespace            = each.value.namespace
  create_namespace     = each.value.create_namespace
  chart                = each.value.chart
  repository           = each.value.repository
  chart_version        = each.value.version
  values_files         = each.value.values_files
  set_values           = each.value.set_values
  set_sensitive_values = each.value.set_sensitive_values
  timeout              = each.value.timeout
  atomic               = each.value.atomic
  wait                 = each.value.wait
  skip_crds            = each.value.skip_crds
  cleanup_on_fail      = each.value.cleanup_on_fail

  depends_on = [terraform_data.apply_prerequisite_crds]
}

module "helm_releases" {
  source   = "../../modules/helm_release"
  for_each = var.helm_releases

  release_name         = each.key
  namespace            = each.value.namespace
  create_namespace     = each.value.create_namespace
  chart                = each.value.chart
  repository           = each.value.repository
  chart_version        = each.value.version
  values_files         = each.value.values_files
  set_values           = each.value.set_values
  set_sensitive_values = each.value.set_sensitive_values
  timeout              = each.value.timeout
  atomic               = each.value.atomic
  wait                 = each.value.wait
  skip_crds            = each.value.skip_crds
  cleanup_on_fail      = each.value.cleanup_on_fail

  depends_on = [module.helm_cilium]
}