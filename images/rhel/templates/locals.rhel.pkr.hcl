locals {
  image_properties_map = {
      "rhel8" = {
            publisher       = "RedHat"
            offer           = "RHEL"
            sku             = "8-lvm-gen2"
            os_disk_size_gb = coalesce(var.os_disk_size_gb, 75)
      },
      "rhel9" = {
            publisher       = "RedHat"
            offer           = "RHEL"
            sku             = "9-lvm-gen2"
            os_disk_size_gb = coalesce(var.os_disk_size_gb, 75)
      }
  }

  image_properties = local.image_properties_map[var.image_os]
}
