provider "google" {
    project = var.project_id
    region = "us-central"
}

variable "project_id" {
    type = string
    default = "project-a-467112"
}

## to create a random number
resource "random_id" "tf_random_number" {
    byte_length = 4
}

## to create a bucket in cloud
resource "google_storage_bucket" "tf_bucket" {
    name = "dev-${var.project_id}-${random_id.tf_random_number.hex}"
    location = "us-central1"
}

# to store a local file into  cloud bucket storage 
resource "google_storage_bucket_object" "tf_bucket_object" {
    bucket = google_storage_bucket.tf_bucket.id
    name = "sample.txt"                                                     # demofile rename as a samplefile
    source = "C:/Users/sirip/Documents/terraform-b24/use-cases/demo.txt"     # local demo file creates as a sample file
}

# if the file access to everyone we give iam permissions 
resource "google_storage_bucket_iam_member" "public_access" {
  bucket = google_storage_bucket.tf_bucket.id
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

