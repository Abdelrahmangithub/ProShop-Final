# output "cluster_name" {
#   description = "The name of the EKS cluster."
#   value       = module.eks.cluster_name
# }

# output "cluster_endpoint" {
#   description = "The endpoint for the EKS Kubernetes API."
#   value       = module.eks.cluster_endpoint
# }

# output "configure_kubectl" {
#   description = "Command to configure kubectl to connect to the new cluster."
#   value       = "aws eks update-kubeconfig --name ${aws_eks_cluster.eks.name} --region ${var.region}"
# }


output "route53_admin_panel" {
  description = "Name servers for the Route53 hosted zone"
  value = aws_route53_zone.admin_panel.name_servers
}
# output "route53_users_domain" {
#   description = "Name servers for the Route53 hosted zone"
#   value = aws_route53_zone.users_domain.name_servers
# }
