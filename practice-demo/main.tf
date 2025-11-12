# meta-arguments providers

# 2 vms and 2 subnets and 1 vpc 
# one vm can create in on subnet and another vm can create anitehr subnet 

provider "google" {
    project = var.project_id
    region = "us-central1"
}


variable "project_id" {
    type = string
    default = "project-a-467112"
}


resource "google_compute_network" "tf_network" {
    name = "my-network"
    auto_create_subnetworks = false
}

variable "subnets_new" {
    type = map(object({
      region = string
      ip_cidr_range = string
    }))
    default = {
      "my-newsubnet" = {
        region = "us-central1"
        ip_cidr_range = "10.1.0.0/16"
        
      },
      "old-subnet" = {
        region = "us-east4"
        ip_cidr_range = "10.2.0.0/16"
      }
    }
  
}


resource "google_compute_subnetwork" "tf_subnet" {
    for_each = var.subnets_new
    name = each.key
    region = each.value.region
    ip_cidr_range = each.value.ip_cidr_range
    network = google_compute_network.tf_network.id
}

variable "new-vms" {
    type = map(object({
      zone = string
      machine_type = string
      subnet_key = string
  
    }))
    default = {
      "vm-name" = {
        zone = "us-central1-a"
        machine_type = "e2-micro"
        subnet_key = "my-newsubnet"
        
      },
      "new-vm-name" ={
        zone = "us-east4-a"
        machine_type ="e2-medium"
        subnet_key = "old-subnet"
       
      }
    }
  
}

resource "google_compute_instance" "tf_vm" {
    for_each = var.new-vms
    name  = each.key
    zone = each.value.zone
    machine_type =each.value.machine_type
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
      subnetwork = google_compute_subnetwork.tf_subnet[each.value.subnet_key].id
    }
}


