# terraform {
#   required_version = "v1.13.1"
#   required_providers {
#     google = {
#         version = "~>6.0"
#         source = "hashicorp/google"
#     }
#   }
#   backend "gcs" {
#     bucket = "my-new-bucket-usecase"
#     prefix = "state/dev"
    
#   }
# }