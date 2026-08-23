variable "release_name" {
  description = "Nome do release Helm"
  type        = string
}

variable "namespace" {
  description = "Namespace do Kubernetes"
  type        = string
}

variable "create_namespace" {
  description = "Criar namespace se não existir"
  type        = bool
  default     = false
}

variable "chart" {
  description = "Nome do chart"
  type        = string
}

variable "repository" {
  description = "URL do repositório (incluindo oci:// se aplicável)"
  type        = string
  default     = null
}

variable "chart_version" {
  description = "Versão do chart"
  type        = string
}

variable "values_files" {
  description = "Lista de caminhos para arquivos values.yaml (relativos ao root module)"
  type        = list(string)
  default     = []
}

variable "set_values" {
  description = "Valores adicionais via bloco set"
  type = list(object({
    name  = string
    value = string
    type  = optional(string, "auto")
  }))
  default = []
}

variable "set_sensitive_values" {
  description = "Valores sensíveis via bloco set_sensitive"
  type = list(object({
    name  = string
    value = string
    type  = optional(string, "auto")
  }))
  default = []
}

variable "timeout" {
  description = "Timeout para operações Helm em segundos"
  type        = number
  default     = 300
}

variable "atomic" {
  description = "Se true, faz rollback em caso de falha"
  type        = bool
  default     = true
}

variable "wait" {
  description = "Aguardar recursos ficarem prontos"
  type        = bool
  default     = true
}

variable "skip_crds" {
  description = "Se true, pula a instalação de CRDs"
  type        = bool
  default     = false
}

variable "cleanup_on_fail" {
  description = "Se true, remove recursos em caso de falha no upgrade"
  type        = bool
  default     = true
}