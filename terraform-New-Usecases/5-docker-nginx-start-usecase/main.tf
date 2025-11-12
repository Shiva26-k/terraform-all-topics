provider "google" {
    project = "shivakumar-475108"

}
variable "region" {
    type = string
    default = "us-central1"
}
resource "google_compute_instance" "tf_vm1" {
    name = "old-vm"
    zone = "${var.region}-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
      access_config {
        nat_ip = google_compute_address.tf_static.address
      }
    }
    metadata_startup_script = file("startup-script.sh")
  
}

resource "google_compute_address" "tf_static" {
    name = "new-static"
    region = var.region
}