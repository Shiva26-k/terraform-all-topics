project_id = "project-a-467112"
region = "us-central1"
# zone = "us-central1-a"
vpc_name = "new-vpc"
subnet_name = "new-subnet"
subnet_cidr = "10.6.0.0/16"
# vm_name = "my-vm"
# machine_type = "e2-medium"
vm_tags = [ "i27-ssh-network", "i27-web-server" , "shiva-add-new-tag"]


vm_list = [ 
    {
        name = "first-vm"
        zone = "us-central1-a"
        machine_type = "e2-small"
        tags = [ "new-tag" , "old-tag" ]
    },
    {
        name = "second-vm"
        zone = "us-central1-b"
        machine_type = "e2-large"
        tags = [ "1st-tag" , "2nd-tag" ]
    }
]