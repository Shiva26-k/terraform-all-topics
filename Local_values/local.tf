provider "google" {
    project = var.project_id
    region = var.region
  
}

variable "project_id" {
    type = string
    default =  "project-a-467112"
  
}
variable "region" {
    type = string
    default = "us-central1"
  
}

variable "bucket_name" {
    type = string
    default = "New-bucket-from-terraform-to-cloud"
  
}

variable "env" {
    type = string
    default = "dev"
  
}

# irrespect of cloud (it is applicable for all providers)
resource "random_id" "name" {
  byte_length = 4
}

locals {
    #bucketName comes like env 
    name_prefix = "${var.env}-application"
    bucket_name = "${local.name_prefix}-bucket-${var.project_id}-${random_id.name.hex}"
    #          -- calling local name_prefix ---withprojectid-----anynumber     # hex means random  number  
    region = var.region    #(it means we can variable in local block also)
    storage_class =  "STANDARD"
    instanve_name = "${local.name_prefix}-vm"    # dev-application-vm
    machine_type = var.env == "prod" ? "n2-standard-4" : "e2-medium"
}


##create a GCS Buckets
resource "google_storage_bucket" "tf_gcs" {
    name = local.bucket_name     #---> cant be overwritten
    location =local.region       #---> or    var.region
    storage_class = local.storage_class
  
}


# creation of GCE vm
resource "google_compute_instance" "tf_vm" {
    name = local.instanve_name
    machine_type = local.machine_type
    zone = "${var.region}-a"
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
  
}