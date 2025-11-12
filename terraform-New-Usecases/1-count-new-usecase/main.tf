provider "google" {
  project = "shivakumar-475108"
  region = var.region
}

variable "region" {
    type = string
    default = "us-central1"
}

resource "google_compute_instance" "tf_vm" {
    count = 2
    name = "new-vm-${count.index}"
    zone = "${var.region}-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
      access_config {
        // public ip
      }
    }
  
}