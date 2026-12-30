terraform {
  backend "s3" {
    bucket       = "ci-cd-githubactions-prod-tfstate-791359099345-us-east-1"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
