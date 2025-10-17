#тут вписываем свой ssh ключ
variable "ssh_key" {
  description = "My SSH public key"
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE+0w1YMQh97Jv/of4F+jugqmEFEeVzbMKsO4heB0wDy destern62@mail.ru"
}

variable "password" {
  description = "my PVE password"
  type        = string
  default     = "12345678"
}
