"mythic" = {
  name               = "mythic"
  linux_sku          = "22_04-lts-gen2"
  linux_version      = "latest"
  private_ip_address = "{{ip_range}}.200"
  password           = "mythic"
  size               = "Standard_B2ms"  # 2cpu/8G
}
