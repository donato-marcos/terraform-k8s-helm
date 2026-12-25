# Terraform Kubernetes Helm — Addons & Base Infrastructure

Camada intermediária de Infraestrutura como Código (IaC) para instalar e gerenciar **Helm charts base** em clusters Kubernetes já provisionados, utilizando **Terraform / OpenTofu** e o provider `hashicorp/helm`.

## Objetivo

Separar o ciclo de vida dos **addons essenciais do cluster** (CNI, segurança, observabilidade e GitOps) tanto do bootstrap do Kubernetes quanto das aplicações gerenciadas via ArgoCD:

1. **VMs (KVM/Libvirt):** `Projeto-Terraform-Libvirt-KVM`
2. **Bootstrap do Cluster (Talos):** `Projeto_Terraform_Talos_Bootstrap_NoCloud`
3. **Addons Base (Este repositório):** Instala CNI, runtime security e bootstrap GitOps
4. **Aplicações & Configs (GitOps):** `k8s-configs`

## Estrutura do Projeto

```text
terraform-k8s-helm/
├── environments/
│   └── <ambiente>/
│       ├── main.tf             # Declaração das releases Helm do ambiente
│       ├── providers.tf        # Configuração do provider Helm apontando para o kubeconfig
│       ├── variables.tf        # Variáveis e versões pinadas dos charts
│       └── terraform.tfvars    # Valores específicos do cluster
└── modules/
    └── helm_release/           # Módulo genérico encapsulando o recurso helm_release
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## Pré-requisitos

- Cluster Kubernetes ativo e acessível (ex.: provisionado via Talos Linux)
- Arquivo `kubeconfig` válido configurado na variável `KUBECONFIG` ou no ambiente
- OpenTofu `>= 1.6` ou Terraform `>= 1.5`

## Como Usar

1. **Navegue até o diretório do ambiente:**
   ```bash
   cd environments/<ambiente>
   ```

2. **Exporte o `kubeconfig` do cluster alvo:**
   ```bash
   export KUBECONFIG=~/.kube/config-k8s-cluster
   ```

3. **Inicialize, valide e aplique:**
   ```bash
   tofu init
   tofu plan
   tofu apply
   ```

## Boas Práticas Adotadas

- **Separação de State:** Mantém o estado das releases Helm isolado do estado das VMs e do `etcd` do Talos, evitando recriação acidental do cluster durante upgrades de charts.
- **Versões Pinadas:** Todas as releases especificam explicitamente a versão do chart (`version`) para garantir reprodutibilidade.
- **Módulo Reutilizável:** Padroniza criação de namespaces, timeouts, espera por recursos (`wait`) e injeção de arquivos `values.yaml`.

## Licença

Este projeto está licenciado sob a **MIT License** — veja o arquivo [LICENSE](LICENSE) para detalhes.
