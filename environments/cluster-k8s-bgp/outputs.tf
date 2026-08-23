output "helm_releases" {
  description = "Mapa com metadados de todos os releases Helm instalados"
  value = {
    for k, v in module.helm_releases : k => {
      name      = v.name
      namespace = v.namespace
      chart     = v.chart
      version   = v.version
      status    = v.status
      metadata  = v.metadata
    }
  }
}

output "cilium_metadata" {
  description = "Metadados do release Cilium"
  value       = module.helm_releases["cilium"].metadata
}

output "argocd_metadata" {
  description = "Metadados do release ArgoCD"
  value       = module.helm_releases["argocd"].metadata
}