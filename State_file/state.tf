terraform {
  required_providers {
    google = {
        source = "hashicorp/google"
        version = "~> 5.0"
    }
  }
}

provider "google" {
    project = var.project_id
    region = var.region
  
}

resource "google_compute_network" "tf_vpc" {
    name = "new-vpc-state-demo"
    auto_create_subnetworks = false
    description = "Terraform state demp vpc"
  
}

resource "google_compute_subnetwork" "tf_subnet" {
    name = "new-subnet-demo"
    ip_cidr_range = "10.1.0.0/16"
    region = var.region
    network = google_compute_network.tf_vpc.id
  
}

resource "google_compute_firewall" "tf_firewall" {
    name = "firewall-state-ssh"
    priority = 1000
    allow {
      ports = ["22"]
      protocol = "tcp"
    }
    network = google_compute_network.tf_vpc.id
    source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_instance" "demo-vm" {
    name = "state-vm"
    machine_type = "e2-medium"
    zone = "${var.region}-a"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnet.id   
    }
  
}

output "vm_name" {
    value = google_compute_instance.demo-vm.name
  
}

output "vpc_name" {
    value = google_compute_network.tf_vpc.name
  
}

output "firewall_name" {
    value = google_compute_firewall.tf_firewall.name
  
}