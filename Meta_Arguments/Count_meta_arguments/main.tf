provider "google" {
    project = "project-a-467112"
    region = "us-central1"
  
}

resource "google_compute_network" "tf_network" {
    name = "my-vpc"
    auto_create_subnetworks = false
}
variable "count_vm" {
    type = number
    default = 2
}

resource "google_compute_subnetwork" "tf_subnet" {
    name = "my-subnet1"
    ip_cidr_range = "10.0.0.0/16"
    region = "us-central1"
    network = google_compute_network.tf_network.id
  
}


resource "google_compute_instance" "tf_vm" {
    count = var.count_vm
    name = "dev-vm-${count.index}"
    # name = "dev-vm-${var.count_of_vm ? 1: 2}"
    zone = "us-central1-a"
    machine_type = "e2-medium"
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



###########################By using condition to craete a vm or not ######################

#varibale for vm
# variable "create_of_vm" {
#     type = bool
#     default = true
  
# }


# resource "google_compute_instance" "tf_vm" {
#     count = var.create_of_vm ? 9: 0
#     name = "dev-${count.index}"
#     zone = "us-central1-a"
#     machine_type = "e2-medium"
#     boot_disk {
#       initialize_params {
#         image = "debian-cloud/debian-12"
#       }
#     }
#     network_interface {
#       network = "default"
#       access_config {
        
#       }
#     }
  
# }





#################  by using varibale and to pass dynamic value   ###########

variable "count_vm" {
    type = number
    default = 2
  
}

resource "google_compute_instance" "tf_vm" {
    count = var.count_vm
    name = "dev-vm-${count.index}"
    # name = "dev-vm-${var.count_of_vm ? 1: 2}"
    zone = "us-central1-a"
    machine_type = "e2-medium"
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