provider "google" {
    project = "project-a-467112"
    region = "us-central1"
  
}
variable "zones" {
  type = string
  
}

resource "google_compute_network" "tf_vpc" {
    name = "${terraform.workspace}-vpc"
    auto_create_subnetworks = true
  
}
resource "google_compute_instance" "tf_vm" {
    name = "${terraform.workspace}-vm"
    zone = var.zones
    machine_type =  "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-11"
      }
    }
    network_interface {
        network = google_compute_network.tf_vpc.name
    }
}