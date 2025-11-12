provider "google" {
    project = "shivakumar-475108"
  
}

resource "google_compute_instance" "tf_vm1" {
    name = "new-vm"
    zone = "us-central1-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
  network_interface {
    network = "default"
    access_config {
      
    }
  }
}