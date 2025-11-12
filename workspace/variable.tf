variable "project_id" {
  type        = string
  description = "Project ID"
  default     = "project-a-467112"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

variable "machine_type" {
  type    = string
  default = "e2-micro"
}
