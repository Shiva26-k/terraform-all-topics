# creating vpc
resource "google_compute_network" "tf_vpc" {
  name = "new-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "tf_subnet" {
    name = "new-subnetwork"
    ip_cidr_range = "10.1.0.0/16"
    region = "us-central1"
    network = google_compute_network.tf_vpc.id
}

resource "google_compute_firewall" "tf_fw" {
    name = "my-firewall"
    direction = "INGRESS"
    network = google_compute_network.tf_vpc.id
    priority = 1000
    allow {
      protocol = "tcp"
      ports = ["22","80"]
    }
  source_ranges = ["0.0.0.0/0"]
}