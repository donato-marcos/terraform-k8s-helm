variable "kubeconfig_path" {
  description = "Caminho para o kubeconfig usado pelo provider helm e pelos provisioners locais"
  type        = string
  default     = "~/.kube/config"
}

variable "helm_cilium" {
  description = "Mapa de releases Helm Cilium"
  type = map(object({
    namespace        = string
    create_namespace = optional(bool, false)
    chart            = string
    repository       = optional(string, null)
    version          = string
    values_files     = optional(list(string), [])
    set_values = optional(list(object({
      name  = string
      value = string
      type  = optional(string, "auto")
    })), [])
    set_sensitive_values = optional(list(object({
      name  = string
      value = string
      type  = optional(string, "auto")
    })), [])
    timeout         = optional(number, 300)
    atomic          = optional(bool, true)
    wait            = optional(bool, true)
    skip_crds       = optional(bool, false)
    cleanup_on_fail = optional(bool, true)
  }))
  default = {}
}

variable "helm_releases" {
  description = "Mapa de releases Helm a serem instalados no cluster"
  type = map(object({
    namespace        = string
    create_namespace = optional(bool, false)
    chart            = string
    repository       = optional(string, null)
    version          = string
    values_files     = optional(list(string), [])
    set_values = optional(list(object({
      name  = string
      value = string
      type  = optional(string, "auto")
    })), [])
    set_sensitive_values = optional(list(object({
      name  = string
      value = string
      type  = optional(string, "auto")
    })), [])
    timeout         = optional(number, 300)
    atomic          = optional(bool, true)
    wait            = optional(bool, true)
    skip_crds       = optional(bool, false)
    cleanup_on_fail = optional(bool, true)
  }))
  default = {}
}