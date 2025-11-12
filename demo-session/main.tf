provider "google" {
    project = "shivakumar-475108"
}

resource "google_compute_network" "tf_vpc" {
    name = "new-vpc"
    auto_create_subnetworks = false
}
resource "google_compute_subnetwork" "tf_subnet1" {
    name = "subnet-1"
    ip_cidr_range = "10.1.0.0/16"
    region = "us-central1"
    network = google_compute_network.tf_vpc.id
}

resource "google_compute_subnetwork" "tf_subnet2" {
    name = "subnet-2"
    ip_cidr_range = "10.2.0.0/16"
    region = "us-central1"
    network = google_compute_network.tf_vpc.id
}

variable "vm1" {
    type = map(object({
      zone = string
      subnet = string
    }))
    default = {
      "one" = {
        zone = "us-central1-a"
        subnet = "subnet-1"
      }
      "two" = {
        zone = "us-central1-b"
        subnet =  "subnet-2"
      }
    }  
}

resource "google_compute_instance" "tf_vm1" {
    for_each = var.vm1
    name = each.key
    zone = each.value.zone
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
    network = google_compute_network.tf_vpc.id
    subnetwork = each.value.subnet 
    }
}




#      ............. OR.................


provider "google" {
    project = ""
  
}

resource "google_compute_network" "name" {
    name = "vpc1"
    auto_create_subnetworks = false 
}

locals {
  subnet = {
    subnet1 = {
        cidr = "10.1.0.0/24"
        region = "us-central1"
    }
    subnet2 = {
        cidr = "10.1.1.0/24"
        region = "us-central1"
    }
  }
  instances = {
    instance1 = {
        subnet  = "subnet1"
        zone = "us-central1-a"
    }
    instance2 = {
        subnet  = "subnet2"
        zone = "us-central1-b"
    }
  }
}

resource "google_compute_subnetwork" "name1" {
    for_each = local.subnet
    name = each.key
    ip_cidr_range = each.value.cidr
    region = each.value.region
    network = google_compute_network.name.id
}

resource "google_compute_instance" "name2" {
    for_each = local.instances
    name = each.key
    zone = each.value.zone
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.name1[each.value.subnet].id
      access_config {
        
      }
    }
}