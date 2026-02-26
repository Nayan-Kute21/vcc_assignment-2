resource "google_service_account" "vm_sa" {
  account_id   = "vm-service-account"
  display_name = "VM Service Account"
}
resource "google_project_iam_member" "viewer_user" {
  project = var.project_id
  role    = "roles/viewer"
  member  = "user:nayankishorkute21@gmail.com"
}