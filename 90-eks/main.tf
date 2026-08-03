module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0" # this is module version

  name               = local.common_name_suffix
  # kubernetes_version = "1.33"
  kubernetes_version = var.eks_version  #sess-70

  addons = {  # comes from chat-gpt
    coredns                = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy             = {}
    vpc-cni                = {
      before_compute = true
    }
    metrics-server = {}
  }

  endpoint_public_access = false  # bcz we are not going to give to public, if yes u need to give true
  enable_cluster_creator_admin_permissions = true  # evaru ithe cluster crrete chestoro vallaki admin access

  vpc_id                   = local.vpc_id
  subnet_ids               = local.private_subnet_ids
  control_plane_subnet_ids = local.private_subnet_ids
  create_node_security_group = false
  create_security_group      = false  # we are creating the SG manullly 
  node_security_group_id = local.eks_node_sg_id
  security_group_id = local.eks_control_plane_sg_id



  # # EKS Managed Node Group(s)
  # eks_managed_node_groups = {
  #   blue = {
  #     # create = var.enable_blue
  #     ami_type       = "AL2023_x86_64_STANDARD"
  #     # kubernetes_version = var.eks_nodegroup_blue_version
  #     instance_types = ["m5.xlarge"]
  #     iam_role_additional_policies  = {
  #       amazonEFS = "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy"
  #       amazonEBS = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
  #     }
      
  #     # cluster nodes autoscaling
  #     min_size     = 2
  #     max_size     = 10
  #     desired_size = 2
  #   }
  # }

# sess-69 lo done above




  # EKS Managed Node Group(s)
  eks_managed_node_groups = {
    blue = {
      create = var.enable_blue
      ami_type       = "AL2023_x86_64_STANDARD"
      kubernetes_version = var.eks_nodegroup_blue_version
      instance_types = ["m5.xlarge"]
      iam_role_additional_policies  = {
        amazonEFS = "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy"
        amazonEBS = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
      }
      
      # cluster nodes autoscaling
      min_size     = 2
      max_size     = 10
      desired_size = 2

      taints = {  #sess-70
        upgrade = {
          key = "upgrade"
          value = "true"
          effect = "NO_SCHEDULE"
        }
      }

      labels = {
        nodegroup = "blue"
      }
    }

    green = {
      create = var.enable_green
      ami_type       = "AL2023_x86_64_STANDARD"
      kubernetes_version = var.eks_nodegroup_green_version
      instance_types = ["m5.xlarge"]
      iam_role_additional_policies  = {
        amazonEFS = "arn:aws:iam::aws:policy/service-role/AmazonEFSCSIDriverPolicy"
        amazonEBS = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
      }
      
      # cluster nodes autoscaling
      min_size     = 2
      max_size     = 10
      desired_size = 2

      taints = {
        upgrade = {
          key = "upgrade"
          value = "true"
          effect = "NO_SCHEDULE"
        }
      }

      labels = {
        nodegroup = "green"
      }
    }
  }

  tags = merge(
    local.common_tags,
    {
        Name = local.common_name_suffix
    }
  )
  
}