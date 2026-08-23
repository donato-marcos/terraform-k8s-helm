output "metadata" {
  description = "Metadados completos do release Helm"
  value       = helm_release.this.metadata
}

output "name" {
  description = "Nome do release"
  value       = helm_release.this.name
}

output "namespace" {
  description = "Namespace do release"
  value       = helm_release.this.namespace
}

output "chart" {
  description = "Nome do chart"
  value       = helm_release.this.chart
}

output "version" {
  description = "Versão do chart instalada"
  value       = helm_release.this.version
}

output "status" {
  description = "Status do release (deployed, failed, etc)"
  value       = helm_release.this.status
}

output "manifest" {
  description = "Manifesto YAML renderizado pelo Helm"
  value       = helm_release.this.manifest
  sensitive   = true
}

output "values" {
  description = "Valores computados finais aplicados no release"
  value       = helm_release.this.values
  sensitive   = true
}