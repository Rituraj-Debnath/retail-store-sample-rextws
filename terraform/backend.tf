# =============================================================================
# BACKEND CONFIGURATION FOR MAIN TERRAFORM CODE
# Copy this to your main terraform directory and rename to backend.tf
# =============================================================================

terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket-rex"  
    key            = "eks/terraform.tfstate"
    region         = "ap-south-1"
    use_lockfile   = true 
  }
}
