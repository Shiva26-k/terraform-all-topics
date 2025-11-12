
# instance template in central1
resource "google_compute_instance_template" "tf_insta_temp_central1" {
    name_prefix = "template-central1"
    machine_type = "e2-medium"
    region = "us-central1"
    disk {
      source_image = "ubuntu-os-cloud/ubuntu-2204-lts"
      auto_delete = true
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnet.id
      access_config {
        
      }
    }
    metadata_startup_script = file("script-central.sh")
}

#instance template in east4
resource "google_compute_instance_template" "tf_insta_temp_east4" {
    name_prefix = "template-east4"
    machine_type = "e2-medium"
    region = "us-east4"
    disk {
      source_image = "ubuntu-os-cloud/ubuntu-2204-lts"
      auto_delete = true
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnet.id
      access_config {
        
      }
    }
    metadata_startup_script = file("script-east4.sh")
}