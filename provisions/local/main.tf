provider "google" {
  project = "shivakumar-475108"
  region = "us-central1"
}

resource "google_compute_instance" "tf-vm" {
    name = "local-vm"
    zone = "us-central1-a"
    machine_type = "e2-micro"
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
    provisioner "local-exec" {
      command = "echo 'public ip: ${self.network_interface[0].access_config[0].nat_ip}'"
    }
  
}