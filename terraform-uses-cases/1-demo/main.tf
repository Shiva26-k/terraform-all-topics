provider "google" {
    project = "project-a-467112"
    region = "us-central1"
}
resource "google_compute_instance" "tf_instance" {
    name = "new-dev-vm"
    zone = "us-central1-a"
    machine_type = "e2-medium"
    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
   
    metadata = {
      ssh-keys = "boyasai799:${file("C:/Users/sirip/.ssh/id_ed25519.pub")}"
      startup-script = file("docker-script.sh")             # install docker and docker service get start by usinf sciprt
    }

    provisioner "file" {
        source = "./sample.txt"
        destination = "/home/boyasai799/demo.txt"     # local file push into VM
    }
    connection {
  type = "ssh"
  user = "boyasai799"
  private_key = file("C:/Users/sirip/.ssh/id_ed25519")
  host = google_compute_instance.tf_instance.network_interface[0].access_config[0].nat_ip
    }
}

