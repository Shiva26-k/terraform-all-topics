provider "google" {
    project = var.project_id
    region = var.region
  
}

#creation of vpc
resource "google_compute_network" "tf_vpc" {
    name = var.vpc_name
    auto_create_subnetworks = false
  
}

##creation of subnets
resource "google_compute_subnetwork" "tf_subnets" {
    name = var.subnet_name
    network = google_compute_network.tf_vpc.id
    region = var.region
    ip_cidr_range = var.subnet_cidr
  
}


#creation of firewalls for ssh
resource "google_compute_firewall" "tf_ssh_firewall" {
    name = "new-shh-firewall"
    priority = var.ssh_priority
    direction = "INGRESS"
    allow {
      ports = ["22"]
      protocol = "tcp"
    }
    network = google_compute_network.tf_vpc.id
    source_ranges = ["0.0.0.0/0"]
    target_tags = [ "i27-ssh-network-tag", "i27-ssh-new-tag" ]
  
}

#creation of firewall for http
resource "google_compute_firewall" "tf_http_firewall" {
    name = "new-http-firewall"
    priority = var.http_priority
    direction = "INGRESS"
    allow {
      protocol = "tcp"
      ports = ["80"]
    }
    network = google_compute_network.tf_vpc.id
    source_ranges = ["0.0.0.0/0"]
    target_tags = [ "i27-webserver-tag" ]
  
}


#creation of vm
# resource "google_compute_instance" "tf_vm" {
#     name = var.vm_config.name
#     zone = var.vm_config.zone
#     machine_type = var.vm_config.machine_type
#     boot_disk {
#       initialize_params {
#         image = "debian-cloud/debian-12"
#       }
#     }
#     network_interface {
#       subnetwork = google_compute_subnetwork.tf_subnets.id
#       access_config {
        
#       }
#     }

#     # metadata_startup_script = file("${path.module}/startup.sh")
#     metadata_startup_script = var.enable_startup_script ? file("${path.module}/startup.sh") : null


#     tags = var.vm_config.tags
  
# }

###########################     LIST Of Object Example    ###################################
resource "google_compute_instance" "vm_new1" {
    name = var.vm_list[0].name
    zone = var.vm_list[0].zone
    machine_type = var.vm_list[0].machine_type
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnets.id
      access_config {
        
      }
    }
    tags = var.vm_list[0].tags
}


########################## EXAMPLE 2  
resource "google_compute_instance" "vm_new2" {
    name = var.vm_list[1].name
    zone = var.vm_list[1].zone
    machine_type = var.vm_list[1].machine_type
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnets.id
      access_config {
        
      }
    }
    tags = var.vm_list[1].tags
}