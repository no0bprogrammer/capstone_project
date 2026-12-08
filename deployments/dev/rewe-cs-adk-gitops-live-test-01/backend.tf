terraform {
  backend "gcs" {
    bucket = "rewe-cs-adk-gitops-tfstate"
    prefix = "terraform/state/dev/rewe-cs-adk-gitops-live-test-01"
  }
}
