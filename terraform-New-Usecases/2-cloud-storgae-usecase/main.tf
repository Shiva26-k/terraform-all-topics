provider "google" {
    project = var.project_id
}

variable "project_id" {
    type = string
    default = "shivakumar-475108"
}

## to create a random number
resource "random_id" "tf_random" {
    byte_length = 4
}

## to create a bucket in cloud
resource "google_storage_bucket" "tf_bucket" {
  name = "dev-${var.project_id}-${random_id.tf_random.hex}"
  location = "us-central1"
}

# to store a local file into  cloud bucket storage
resource "google_storage_bucket_object" "tf_bucket_object" {
    name = "demo.txt"
    bucket = google_storage_bucket.tf_bucket.id
    source = "C:/Users/sirip/Documents/terraform-b24/terraform-New-Usecases/2-cloud-storgae-usecase/demo.txt"   #local path
}

resource "google_storage_bucket_iam_member" "tf_iam" {
    bucket = google_storage_bucket.tf_bucket.id
    member = "allUsers"
    role = "roles/storage.objectViewer"
  
}