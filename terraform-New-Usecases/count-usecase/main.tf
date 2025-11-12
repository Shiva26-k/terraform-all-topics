provider "google" {
    project = "shivakumar-475108"
    region = var.region
}

variable "region" {
    type = string
    default = "us-central1"
}



resource "google_compute_instance" "tf_vm" {
    name =  "new-vm"
    zone = "${var.region}-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
    metadata_startup_script = file("startup-script.sh")
  
}