#provider "kubernetes" {
#  config_path = "~/.kube/config"
#}

provider "helm" {
  kubernetes = {
    config_path    = "~/.kube/config"
    config_context = "admin@k8s-cluster"
  }
}

provider "null" {
}