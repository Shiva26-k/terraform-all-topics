variable "project_id" {
    description = "This is GCP projct id"
    type = string
    # default = "project-a-467112"
}

variable "region" {
    description = "This region comes from variables"
    type = string
    # default = "us-central1"
  
}


variable "vm_name" {
    description = "Name of the vm"
    type = string
    # default = "new-vm"  
}
variable "machine_type" { 
    description = "Type of vm"
    type = string
    #default = "e2-medium"
}

variable "zone" {
    description = "in which zone the vm place"
    type = string
   # default = "us-central1-a"
  
}