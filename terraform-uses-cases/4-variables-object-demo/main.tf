provider "google" {
    project = var.project_id
    region = var.region
}


resource "google_compute_instance" "tf_vm1" {
    name = var.vm_config[0].name
    zone = var.vm_config[0].zone
    machine_type = var.vm_config[0].machine_type
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
      access_config {   
      }
    }
}



resource "google_compute_instance" "tf_vm2" {
    name = var.vm_config[1].name
    zone = var.vm_config[1].zone
    machine_type = var.vm_config[1].machine_type
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
      access_config {   
      }
    }
}

