provider "google" {
    project = "project-a-467112"
    region = "us-central1"
  
}

resource "google_compute_network" "tf_vpc" {
    name = "new-vpc"
    auto_create_subnetworks = false
  
}


variable "subnets" {
    type = map(object({
      cidr_block = string
      region = string 
    }))
    default = {
      "us-central1" = {
        cidr_block = "10.1.0.0/16"
        region = "us-central1"
        
      }
      "us-east4" ={
        cidr_block = "10.4.0.0/16"
        region = "us-east4"
      }
      "us-east3" ={
        cidr_block = "10.2.0.0/24"
        region = "us-east3"
      }
    }
}

resource "google_compute_subnetwork" "tf_subnet" {
    for_each = var.subnets    ## we can call simple var.subnets also
    name = "i27-subnet-${each.key}"
    ip_cidr_range = each.value.cidr_block
    region = each.value.region
    network = google_compute_network.tf_vpc.id
}
