resource "google_compute_instance_template" "template" {
  name_prefix  = "vm-template"
  machine_type = "e2-micro"

  disk {
    source_image = "debian-cloud/debian-11"
    auto_delete  = true
    boot         = true
  }

  network_interface {
    network = google_compute_network.vpc.id
    access_config {}
  }

  metadata_startup_script = file("startup.sh")
}