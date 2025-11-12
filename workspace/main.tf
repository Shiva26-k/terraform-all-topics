provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

resource "google_compute_instance" "tf_vm" {
  name         = "vm-${terraform.workspace}"   # Workspace-specific name
  machine_type = var.machine_type
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }
  network_interface {
    network = google_compute_network.tf_vpc.id
  }
}

resource "google_compute_network" "tf_vpc" {
  name                    = "vpc-${terraform.workspace}"
  auto_create_subnetworks = true
}
