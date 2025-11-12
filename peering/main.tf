provider "google" {
    project = "project-a-467112"
    region = "us-central1"
}


resource "google_compute_network" "tf_vpc1" {
    name = "my-vpc1"
    auto_create_subnetworks = false
}

resource "google_compute_network" "tf_vpc2" {
    name = "my-vpc2"
    auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "tf_subnetwork1" {
  name = "my-subnet1"
  ip_cidr_range = "10.1.0.0/16"
  region = "us-central1"
  network = google_compute_network.tf_vpc1.id
}

resource "google_compute_subnetwork" "tf_subnetwork2" {
  name = "my-subnet2"
  ip_cidr_range = "10.2.0.0/16"
  region = "us-east4"
  network = google_compute_network.tf_vpc2.id
}

resource "google_compute_firewall" "tf_fw1" {
    name = "new-firewall1"
    network = google_compute_network.tf_vpc1.id
    priority = 1000
    allow {
      protocol = "all"
    }
    source_ranges = ["0.0.0.0/0"]
    direction = "INGRESS"
}

resource "google_compute_firewall" "tf_fw2" {
    name = "new-firewall2"
    network = google_compute_network.tf_vpc2.id
    priority = 1000
    allow {
      protocol = "all"
    }
    source_ranges = ["0.0.0.0/0"]
    direction = "INGRESS"
}


resource "google_compute_instance" "tf_vm" {
    name = "vm-1"
    zone = "us-central1-a"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnetwork1.id
      access_config {
        
      }
    }
    metadata_startup_script = file("script.sh")
  
}

resource "google_compute_instance" "tf_vm2" {
    name = "vm-2"
    zone = "us-east4-a"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
        access_config {
          
        }

      subnetwork = google_compute_subnetwork.tf_subnetwork2.id
    }
  metadata_startup_script = file("script.sh")
}

resource "google_compute_network_peering" "tf_peering" {
    name = "peering-vpc1-vpc2"
    network = google_compute_network.tf_vpc1.id
    peer_network = google_compute_network.tf_vpc2.id
}

resource "google_compute_network_peering" "tf_peering1" {
    name = "peering-vpc2-vpc1"
    network = google_compute_network.tf_vpc2.id
    peer_network = google_compute_network.tf_vpc1.id
}