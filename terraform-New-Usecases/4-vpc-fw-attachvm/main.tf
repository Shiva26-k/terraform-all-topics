provider "google" {
    project = "shivakumar-475108"
}
variable "region" {
    type = string
    default = "us-central1"
}

resource "google_compute_network" "tf_vpc" {
    name = "my-vpc-1"
    auto_create_subnetworks = false 
}

resource "google_compute_subnetwork" "tf_subnet" {
    name = "my-subnetwork"
    ip_cidr_range = "10.0.0.0/16"
    region = var.region
    network = google_compute_network.tf_vpc.id
}

resource "google_compute_firewall" "tf_fw" {
    name = "my-firewall"
    priority = 1000
    network = google_compute_network.tf_vpc.id
    source_ranges = ["0.0.0.0/0"]
    allow {
      ports = [ "22" , "8080" ]
      protocol = "tcp"
    }
}

resource "google_compute_instance" "tf_vm1" {
    name = "my-vm-1"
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
        //
      }
    }
  
}