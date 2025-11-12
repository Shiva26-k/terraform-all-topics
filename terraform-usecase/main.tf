provider "google" {
    project = "shivakumar-475108"
    region = "us-central1"
  
}

data "google_compute_network" "tf_network" {
    name = "shiva-vpc"
}

data "google_compute_subnetwork" "tf_subnet" {
  name = "shiva-subnet"                                   
}

resource "google_compute_firewall" "tf_firewall" {
    name = "new-firewall"
    network = data.google_compute_network.tf_network.id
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
      subnetwork = data.google_compute_subnetwork.tf_subnet.id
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