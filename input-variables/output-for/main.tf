
provider "google" {
    project = "project-a-467112"
    region = "us-central1"
  
}


variable "vm_name" {
    type = string
    default = "new-vm"
}

variable "machine_type" {
    type = string
    default = "e2-medium"
}

variable "count_number" {
    type = number
    default = 2
  
}

resource "google_compute_instance" "tf_vm" {
    count = var.count_number
    name = "${var.vm_name}-${count.index}"
    zone = "us-central1-a"
    machine_type = var.machine_type
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      access_config {
        nat_ip = google_compute_address.ip_address.address // static -ip 
      }
    }

  
}
  ##static -ip
resource "google_compute_address" "ip_address" {
    name = "static-ip"
  
}


## for loop to get  all vm  names in list 
# {for item in list : transformed_item}
output "all_instance_names" {
    description = "list of all vms"
    value = [for instance in google_compute_instance.tf_vm : instance.name]
  
}


## if you want all vm names and vm ID's    
# {for item in list : key ==> value }
output "all_vm_names_to_IDs" {
    value = {
        for instance in google_compute_instance.tf_vm : instance.name => instance.id
    }
  
}


## if you have for map to multiple outputs
output "multiple_values" {
    value = {
        for instance in google_compute_instance.tf_vm : instance.name => {
            id = instance.id
            machine_type = instance.machine_type
            zone = instance.zone
        }
    }
  
}  