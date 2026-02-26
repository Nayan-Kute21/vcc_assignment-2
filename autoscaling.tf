resource "google_compute_region_instance_group_manager" "mig" {
  name               = "mig"
  base_instance_name = "autoscale"
  region             = var.region

  version {
    instance_template = google_compute_instance_template.template.id
  }

  target_size = 1
}

resource "google_compute_region_autoscaler" "autoscaler" {
  name   = "autoscaler"
  region = var.region
  target = google_compute_region_instance_group_manager.mig.id

  autoscaling_policy {
    max_replicas = 5
    min_replicas = 1

    cpu_utilization {
      target = 0.6
    }
  }
}   