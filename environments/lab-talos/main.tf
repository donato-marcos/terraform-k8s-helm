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
}