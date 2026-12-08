terraform {
  backend "gcs" {
    bucket = "rewe-cs-adk-gitops-tfstate"
    prefix = "terraform/state/dev/test-vm-stack"
  }
}
