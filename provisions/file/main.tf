provider "google" {
  project = "shivakumar-475108"
  region  = "us-central1"
}

resource "google_compute_instance" "tf_vm1" {
  name         = "new-vm"
  zone         = "us-central1-a"
  machine_type = "e2-micro"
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
    ssh-keys = "ubuntu:${file("~/.ssh/id_ed25519.pub")}" 
  }
  provisioner "file" {
    source      = "test.txt"
    destination = "/tmp/demo.txt"
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/.ssh/id_ed25519")
      host        = self.network_interface[0].access_config[0].nat_ip
    }
  }
}



