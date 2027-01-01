terraform {
  backend "s3" {
    region       = "us-east-1"
    bucket       = "ugns-use1-terraform-state"
    use_lockfile = true
    profile      = "terraform-state"
    encrypt      = true
  }
}
