provider "google" {
    project = "project-a-467112"
    region = "us-central1"
}

resource "google_compute_network" "tf_vpc" {
    name = "my-vpc"
    auto_create_subnetworks = true
}
resource "google_compute_subnetwork" "tf_subnet" {
    name = "my-subnet"
    region = "us-central1"
    ip_cidr_range = "10.0.0.0/16"
    network = google_compute_network.tf_vpc.id
}

resource "google_compute_firewall" "tf_firewall" {
    name = "new-firewall"
    network = google_compute_network.tf_vpc.id
    priority = 1000
    source_ranges = [ "0.0.0.0/0" ]
    allow {
      ports = [ "22" , "8080" ]
      protocol = "tcp"
    }
    target_tags = [ "ssh"]
}
resource "google_compute_instance" "tf_vm" {
    name = "my-new-vm"
    machine_type = "e2-medium"
    zone = "us-central1-a"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnet.id
      access_config {
        nat_ip = google_compute_address.tf_static_ip.address
      }
    }
    tags = [ "ssh" ]
    metadata_startup_script = file("startup-script.sh")
}
resource "google_compute_address" "tf_static_ip" {
    name = "my-static"  
}
