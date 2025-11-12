resource "google_compute_subnetwork" "tf_subnet" {
    name = var.subnetwork_name
    ip_cidr_range = var.ip_cidr_range
    region = var.region
    network = var.vpc_id
}