#
provider "google" {
    project = "project-a-467112"
    region = "us-central1"
}

provider "google" {
    project = "nth-fort-467109-c4"
    region = "europe-north1"

    #meta argument
    alias = "project_b"
}

# creation of vpc in project-a by default
resource "google_compute_network" "vpc_tf" {
    name = "new-network"
    auto_create_subnetworks = false
  
}

#creation of subnet in project-a
resource "google_compute_subnetwork" "subnet_tf" {
    name = "new-subnet"
    ip_cidr_range = "10.1.0.0/16"
    region = "us-central1"
    network = google_compute_network.vpc_tf.id
  
}



#creation of network in project-b by using alias 
resource "google_compute_network" "tf_vpc1" {
    name = "old-network"
    auto_create_subnetworks = false
    provider = google.project_b
  
}
# creation of subnet in project -b 
resource "google_compute_subnetwork" "tf_subnet1" {
    name = "old-subnet"
    ip_cidr_range = "10.2.0.0/16"
    region = "europe-north1"
    network = google_compute_network.tf_vpc1.id
    provider = google.project_b
  
}