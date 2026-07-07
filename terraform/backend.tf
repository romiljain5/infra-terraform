# OWASP A02: terraform state stored without encryption (local backend demo)
terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}
