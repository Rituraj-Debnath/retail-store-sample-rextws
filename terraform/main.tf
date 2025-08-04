# =============================================================================
# MAIN INFRASTRUCTURE RESOURCES , Updated by Rex !
# =============================================================================

# =============================================================================
# VPC CONFIGURATION
# =============================================================================

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "${var.cluster_name}-vpc"
  cidr = var.vpc_cidr

  azs             = local.azs
  public_subnets  = local.public_subnets
  private_subnets = local.private_subnets

  # NAT Gateway configuration
  enable_nat_gateway = true
  single_nat_gateway = var.enable_single_nat_gateway

  # Internet Gateway
  create_igw = true

  # DNS configuration
  enable_dns_hostnames = true
  enable_dns_support   = true

  # Taking control and managing the default resources that is created automatically by aws while vpc creation like subnet, route table n more.. 
  manage_default_network_acl    = true
  default_network_acl_tags      = { Name = "${var.cluster_name}-default-nacl" }
  manage_default_route_table    = true
  default_route_table_tags      = { Name = "${var.cluster_name}-default-rt" }
  manage_default_security_group = true
  default_security_group_tags   = { Name = "${var.cluster_name}-default-sg" }

  # Apply Kubernetes-specific tags to subnets
  public_subnet_tags  = merge(local.common_tags, local.public_subnet_tags)
  private_subnet_tags = merge(local.common_tags, local.private_subnet_tags)

  tags = local.common_tags
}

# =============================================================================
# EKS CLUSTER CONFIGURATION with AUTO mode enabled ! 
# =============================================================================


####### Here the module name is reatail_app_eks ,, which i can change in future for any other projects to use all the terraform files for 
####### future usage,,,also i must also update all references in  Terraform code that use module.retail_app_eks to the new module name. For example:

####### module.retail_app_eks.cluster_name becomes module.dev_eks_cluster.cluster_name

####### module.retail_app_eks.cluster_endpoint becomes module.dev_eks_cluster.cluster_endpoint


module "retail_app_eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.31"

  # Basic cluster configuration
  cluster_name    = local.cluster_name
  cluster_version = var.kubernetes_version

  # Cluster access configuration 
  cluster_endpoint_public_access           = true
  cluster_endpoint_private_access          = true
  enable_cluster_creator_admin_permissions = true

  # ✅ Restrict public access to only your IP or office range (Highly Recommended for Prod)
  # cluster_endpoint_public_access_cidrs = ["203.0.113.5/32"]  # Replace with your IP or range



  # EKS Auto Mode configuration - and its a new feature.
  cluster_compute_config = {
    enabled    = true
    node_pools = ["general-purpose"]
  }

## in eks auto mode , aws will do automatically horizontal and vertical scaling based on the loads and traffic and will choose differnt type of 
  # instances automatically.

  # Using the same previously created vpc for my eks.
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  # KMS configuration to avoid conflicts and its a optional step!
  create_kms_key = true
  kms_key_description = "EKS cluster ${local.cluster_name} encryption key"
  kms_key_deletion_window_in_days = 7
  
  # Cluster logging (optional - can be expensive)
  cluster_enabled_log_types = []

  tags = local.common_tags
}
