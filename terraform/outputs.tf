# output "cluster_name" {
#   description = "The name of the EKS cluster."
#   value       = module.eks.cluster_name
# }

# output "cluster_endpoint" {
#   description = "The endpoint for the EKS Kubernetes API."
#   value       = module.eks.cluster_endpoint
# }

output "configure_kubectl" {
  description = "Command to configure kubectl to connect to the new cluster."
  value       = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.region}"
}