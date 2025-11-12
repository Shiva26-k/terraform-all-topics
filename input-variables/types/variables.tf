##   Strings
 variable "project_id" {
    description = "This is project ID"
    type = string
    default = "project-a-467112"
}

variable "region" {
    type = string
    default = "us-central1"
  
}

# variable "zone" {
#     type = string
#     default = "us-central-a"
  
# }

variable "vpc_name" {
    type = string
    default = "new-vpc"
  
}

variable "subnet_name" {
    type = string
    default = "new-subnet"
  
}

variable "subnet_cidr" {
    type = string
    default = "10.6.0.0/16"
  
}

# variable "vm_name" {
#     type = string
#     default = "my-vm"
  
# }

# variable "machine_type" {
#     type = string
#     default = "e2-micro"
  
# }



## number
variable "ssh_priority" {
    type = number
    default = 1000
  
}
variable "http_priority" {
    type = number
    default = 1000
  
}

##  bool
variable "enable_startup_script" {
    type = bool
    default = true
  
}

##  list of strings 
variable "vm_tags" {
    type = list(string)
    # default = [ "i27-ssh-network", "i27-web-server" ]
  
}


#map of strings
variable "environment" {
    type = string
    default = "stage"
  
}

variable "machine_types" {
    type = map(string)
    default = {
      "dev" = "e2-micro"
      "stage" = "e2-medium"
    }
  
}

## Objects
# variable "vm_config" {
#     type = object({
#       name = string
#       machine_type = string
#       zone = string
#       tags = list(string)

#     })
#     default = {
#       name = "old-vm"
#       machine_type = "e2-small"
#       zone = "us-central1-a"
#       tags = [ "tag1" , "tag2" ]
#     }
  
# }


## list of objects

variable "vm_list" {
    description = "List of vms"
    type = list(object({
      name = string
      zone = string
      machine_type = string
      tags = list(string)
    }))
  
}