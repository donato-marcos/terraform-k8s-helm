resource "helm_release" "this" {
  name             = var.release_name
  namespace        = var.namespace
  create_namespace = var.create_namespace

  chart      = var.chart
  repository = var.repository
  version    = var.chart_version

  values = [
    for f in var.values_files : file(f)
  ]

  set = [
    for s in var.set_values : {
      name  = s.name
      value = s.value
      type  = s.type
    }
  ]

  set_sensitive = [
    for s in var.set_sensitive_values : {
      name  = s.name
      value = s.value
      type  = s.type
    }
  ]

  timeout         = var.timeout
  atomic          = var.atomic
  wait            = var.wait
  skip_crds       = var.skip_crds
  cleanup_on_fail = var.cleanup_on_fail
}