provider "google" {
    project = "project-a-467112"
}

resource "google_compute_instance" "tf_vm" {
  name = "dev-vm"
#   zone = "us-central1-a"
zone = "us-central1-c"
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
  lifecycle {
    create_before_destroy = true
    prevent_destroy = true
    ignore_changes = [ 
        metadata_startup_script
     ]
  }
  metadata_startup_script = "This is yaml file"
}