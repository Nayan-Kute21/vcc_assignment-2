resource "google_compute_network" "vpc" {
  name = "autoscale-vpc"
  auto_create_subnetworks = true
}