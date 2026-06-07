module "eks" {

  source  = "terraform-aws-modules/eks/aws"
  version = "20.31.6"

  cluster_name    = "prod-eks"
  cluster_version = "1.31"

  subnet_ids = module.vpc.private_subnets

  vpc_id = module.vpc.vpc_id

  enable_irsa = true

  cluster_endpoint_public_access = true

  eks_managed_node_groups = {

    worker = {

      instance_types = ["t3.medium"]

      min_size     = 2
      max_size     = 4
      desired_size = 2

    }

  }

  cluster_addons = {

    coredns = {}

    kube-proxy = {}

    vpc-cni = {}

    aws-ebs-csi-driver = {}

  }

}
