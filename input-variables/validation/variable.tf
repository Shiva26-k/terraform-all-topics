variable "env" {
    type = string
    validation {
      condition = contains(["dev" ,"test" ,"stage"], var.env)
      error_message = "The env must be : dev,stage,test "
    }

}

variable "region"{
    type = string
    validation {
      condition = contains(["us-central1","us-east4"],var.region)
      error_message = "the region deploy in us-central1,us-east4"
    }
  
}

variable "disk_size"{
    type = number
    validation {
      condition = var.disk_size >= 10
      error_message = "Disk size should be more than 10"
    }
  
}