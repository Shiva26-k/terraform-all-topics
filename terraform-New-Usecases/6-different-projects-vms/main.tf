provider "google" {
  project = "shivakumar-475108"
  region = "us-central1"
}
provider "google" {
    project = "nth-fort-467109-c4"
    region = "us-central1"
    alias = "project_A"
}

resource "google_compute_instance" "tf_vm1" {
    name = "old-vm1"
    zone = "us-central1-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
    }
}
resource "google_compute_instance" "tf_vm2" {
    name = "old-vm2"
    zone = "us-central1-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
    }
    provider = google.project_A
}

