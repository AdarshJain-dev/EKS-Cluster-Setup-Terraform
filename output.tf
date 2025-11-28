output "kubeconfig_command" {
  value = "aws eks update-kubeconfig --region ${var.region} --name ${module.eks.cluster_id}"
}

output "cluster_name" {
  value = module.eks.cluster_id
}