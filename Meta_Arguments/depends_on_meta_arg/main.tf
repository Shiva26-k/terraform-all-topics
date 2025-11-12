provider "google" {
    project = var.project_id
    region = "us-central1"
  
}


variable "service_account" {
    type = string
    default = "i27-shiva-demo"
  
}


variable "project_id" {
    type = string
    default = "project-a-467112"
  
}
resource "google_service_account" "service_account" {
    account_id = var.service_account
    depends_on = [ 
        null_resource.delay_sa
         ]
  
}

resource "null_resource" "delay_sa" {
    provisioner "local-exec" {
      command = "echo 'simulating IAM delay' && sleep 30"
    }
  
}

resource "google_compute_instance" "tf_vm" {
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
    service_account {
      email = "${var.service_account}@${var.project_id}.iam.gserviceaccount.com"
      scopes = [ "cloud-platform" ]
    }
    depends_on = [ google_service_account.service_account, null_resource.delay_sa ]
  
}