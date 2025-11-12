provider "google" {
    project = "project-a-467112"
    region = "us-central1"
  
}

resource "google_compute_network" "tf_network" {
    name = "new-vpc"
    auto_create_subnetworks = false
  
}

resource "google_compute_subnetwork" "tf_subnet" {
    name = "new-subnet"
    network = google_compute_network.tf_network.id
    region = "us-central1"
    ip_cidr_range = "10.0.0.0/16"
}

resource "google_compute_firewall" "tf_firewall" {
    name = "new-http-firewall"
    direction = "INGRESS"
    priority = 1000
    allow {
      ports = ["22"]
      protocol = "tcp"
    }
    network = google_compute_network.tf_network.id
    source_ranges = ["0.0.0.0/0"]
    target_tags = [ "new-http-tag" , "old-tag" ]
}



resource "google_compute_firewall" "tf_firewall-2" {
    name = "new-firewall-ssh"
    direction = "INGRESS"
    priority = 1000
    allow {
      ports = ["80"]
      protocol = "tcp"
    }
    network = google_compute_network.tf_network.id
    source_ranges = ["0.0.0.0/0"]
    target_tags = [ "old-ssh-tag" ]
}


resource "google_compute_instance" "tf_vm" {
    name = "present-vm"
    zone = "us-central1-a"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnet.id
      access_config {
        //
      }
    }
    
}
