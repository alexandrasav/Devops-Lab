#определяем id, имя ВМ, целевой сервер и ресурсы ВМ.
resource "proxmox_vm_qemu" "test" {
  vmid             = 101
  name             = "test"
  target_node      = "MiWiFi-RB03-srv"
  agent            = 1
  cores            = 2
  memory           = 8192
  boot             = "order=scsi0"
  clone            = "Ubuntu-24.04" #выбираем, с какого темплейта клонируем, в нашем случае это темплейт Ubuntu 24
  full_clone       = true
  scsihw           = "virtio-scsi-single"
  vm_state         = "stopped"
  automatic_reboot = true
  nameserver = ""
  ipconfig0  = "ip=192.168.0.180/24,gw=192.168.0.1"
  skip_ipv6  = true
  sshkeys    = var.ssh_key

  serial {
    id = 0
  }

  # диск на 32 гб
  disks {
    scsi {
      scsi0 {
        disk {
          storage = "local-lvm"
          size    = "32G"
        }
      }
    }
    ide {
      ide2 {
        cloudinit {
          storage = "local-lvm"
        }
      }
    }
  }

  # обычная сеть
  network {
    id     = 0
    bridge = "vmbr0"
    model  = "virtio"
  }
}
