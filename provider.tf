#секция установки провайдера
terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.2-rc04"
    }
  }
}

#секция подключения к кластеру/ноде
provider "proxmox" {
  pm_tls_insecure = true
  pm_api_url      = "https://192.168.31.164:8006/api2/json"
  pm_api_token_id = "root@pam!terraform"
  pm_api_token_secret = "06c61e3c-7911-4849-8096-de4479bad1ad"
}
