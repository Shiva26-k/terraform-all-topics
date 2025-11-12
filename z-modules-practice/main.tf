provider "google" {
  project = var.project_id
  region = var.region1
}


module "vpc" {
  source = "./vpc"
   # source = "git::https://github.com/Shiva26-k/tetrraform-modules.git//modules/vpc
  vpc_name = var.vpc_name1     # arguments will be same as given varibales in each resource file
}

module "subnet" {
    source = "./subnet"
    subnetwork_name = var.subnetwork_name1      
    ip_cidr_range = var.ip_cidr_range1
    region = var.region1
    vpc_id = module.vpc.vpc_id
  
}

module "vm" {
  source = "./gce"
  vm_name = var.vm_name1
  zone = var.zone1
  machine_type = var.machine_type1
  subnet = module.subnet.subnet_id
}
