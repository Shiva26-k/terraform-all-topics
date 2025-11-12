provider "google" {
    project = var.project_id
    region = var.region
}

variable "project_id" {
    type = string
    default = "project-a-467112"
  
}
variable "region" {
    type = string
    default = "us-central1"
}

resource "google_compute_instance" "tf_vm1" {
    name = "demo-vm1"
    zone = "${var.region}-b"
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
   // desired_status = "RUNNING"
    metadata_startup_script = file("script.sh")
}



output "url_link" {
    value = "http://${google_compute_instance.tf_vm1.network_interface[0].access_config[0].nat_ip}:8080"
  
}