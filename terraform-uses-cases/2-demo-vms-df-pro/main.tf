provider "google" {
  project = "project-a-467112"
  region = "us-central1"
}

provider "google" {
    project = "nth-fort-467109-c4"
    region = "us-central1"
    alias = "project_B"
}
# It created by default in default project
resource "google_compute_instance" "tf_vm1" {
    name = "project-a-vm"
    zone = "us-central1-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
        network = "default"
      access_config {
        
      }
    }
}
#It creates in project_B which is mention in alias
resource "google_compute_instance" "tf_vm2" {
    name = "project-b-vm"
    zone = "us-central1-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
        network = "default"
      access_config {
        
      }
    }
    provider = google.project_B
}