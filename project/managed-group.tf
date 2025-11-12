
#Auto scaling  in central
resource "google_compute_autoscaler" "tf_autoscale_central" {
  name = "my-autoscale-central1"
  zone = "us-central1-a"
  autoscaling_policy {
    max_replicas = 2
    min_replicas = 2
    cooldown_period = 60
    
    cpu_utilization {
      target = 60
    }
  }
  target = google_compute_instance_group_manager.tf_managed-grp-central1.id
}


#Auto scaling  in east4
resource "google_compute_autoscaler" "tf_autoscale_east" {
  name = "my-autoscale-east4"
  zone = "us-east4-a"
  autoscaling_policy {
    max_replicas = 2
    min_replicas = 2
    cooldown_period = 60
    
    cpu_utilization {
      target = 60
    }
  }
  target = google_compute_instance_group_manager.tf_managed-grp-east4.id
}


#Health check in central
resource "google_compute_health_check" "tf_healthcheck_central" {
  name = "healthcheck-central"
  check_interval_sec = 30
  timeout_sec = 10
  healthy_threshold = 2
  unhealthy_threshold = 2
  tcp_health_check {
    port = "80"
  }
}

#Health check in east
resource "google_compute_health_check" "tf_healthcheck_east" {
  name = "healthcheck-east"
  check_interval_sec = 30
  timeout_sec = 10
  healthy_threshold = 2
  unhealthy_threshold = 2
  tcp_health_check {
    port = "80"
  }
}

### Managed Group in us-central1-a
resource "google_compute_instance_group_manager" "tf_managed-grp-central1" {
    name = "managed-instance-central1"
    zone = "us-central1-a"
    version {
      instance_template = google_compute_instance_template.tf_insta_temp_central1.id
    }
    base_instance_name = "new-vm-central1"
    target_size = 1
    auto_healing_policies {
      health_check = google_compute_health_check.tf_healthcheck_central.id
      initial_delay_sec = 300
    }
}

### Managed Group in us-east4
resource "google_compute_instance_group_manager" "tf_managed-grp-east4" {
    name = "managed-instance-east4"
    zone = "us-east4-a"
    version {
      instance_template = google_compute_instance_template.tf_insta_temp_east4.id
    }
    base_instance_name = "new-vm-east4"
    target_size = 1
    auto_healing_policies {
      health_check = google_compute_health_check.tf_healthcheck_east.id
      initial_delay_sec = 300
    }
}

