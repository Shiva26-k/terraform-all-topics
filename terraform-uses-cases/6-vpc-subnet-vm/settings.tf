terraform {
  required_version = "v1.13.1"
  required_providers {
    google = {
        version = "~>6.0"
        source = "hashicorp/google"
    }
  }
  backend "gcs" {
    bucket = "my-new-bucket-usecase"     # Already the bucket should be created in cloud 
    prefix = "state/dev"                          #Inside state & dev floder the statefile will be store
    
  }
}