provider "google" {
    project = "project-a-467112"
    region = "us-central1"
}

resource "google_compute_instance" "tf_vm" {
    name = "banthos-${var.env}-vm"  //banthos-dev-vm
    machine_type = "e2-medium"
    zone = "${var.region}-a"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
        size = var.disk_size
      }
    }
    network_interface {
      network = "default"
      access_config {
        // ephemerial
      }
    }
  
}