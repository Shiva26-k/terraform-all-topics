provider "google" {
  project = "project-a-467112"
}
resource "google_compute_instance" "tf_vm" {
    name = "new-vm"
    zone = "us-central1-c"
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