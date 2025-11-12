variable "project_id" {
  type = string
  default = "project-a-467112"
}

variable "region" {
    type = string
    default = "us-central1"
  
}

# variable "vm_config" {
#   type = object({
#     name = string
#     zone = string
#     machine_type = string
#   })
#   default = {
#     name = "vm-name1"
#     zone = "us-central1-a"
#     machine_type = "e2-micro"
#   }
# }

variable "vm_config" {
    type = list(object({
      name = string
      zone = string
      machine_type = string 
    }))
    default = [
    {
      name = "vm-1"
      zone = "us-central1-a"
      machine_type = "e2-micro"
    },
    {
      name = "vm-2"
      zone = "us-east4-a"
      machine_type = "e2-medium"
    }
    ]
  
}