# module "eks" {
#   source  = "terraform-aws-modules/eks/aws"
#   version = "~> 20.0"

#   cluster_name    = var.cluster_name
#   cluster_version = "1.28"

#   vpc_id                         = aws_vpc.main.id
#   subnet_ids                     = aws_subnet.private[*].id
#   cluster_endpoint_public_access = true

#   cluster_security_group_id = aws_security_group.eks_cluster_sg.id

#   iam_role_arn = aws_iam_role.eks_cluster_role.arn

#   eks_managed_node_groups = {
#     main_nodes = {
#       desired_size = 2
#       max_size     = 4
#       min_size     = 1

#       instance_types = [var.node_group_instance_type]


#       additional_security_group_ids = [aws_security_group.eks_node_group_sg.id]
#       iam_role_arn                  = aws_iam_role.eks_node_group_role.arn

#       labels = {
#         role = "general"
#       }
#     }
#   }

#   tags = {
#     Environment = "production"
#     Project     = var.cluster_name
#   }
# }