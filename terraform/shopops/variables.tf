variable "aws_region" {
  description = "Région AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
  default     = "shopops"
}

variable "cluster_name" {
  description = "Nom du cluster EKS (utilisé pour les tags des sous-réseaux)"
  type        = string
  default     = "eks-shopops"
}

variable "vpc_cidr" {
  description = "CIDR du VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR des deux sous-réseaux publics"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "availability_zones" {
  description = "Zones de disponibilité"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}
variable "environment" {
  type    = string
  default = "dev"
}

variable "ecr_repositories" {
  description = "Dépôts ECR à créer"
  type        = list(string)
  default     = ["retail-ui", "retail-catalog", "retail-cart", "retail-orders", "retail-checkout"]
}

variable "eks_version" {
  description = "Version Kubernetes (à confirmer avec l'enseignante)"
  type        = string
  default     = "1.35"
}

variable "node_instance_type" {
  type    = string
  default = "t3.medium"
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "node_min_size" {
  type    = number
  default = 1
}

variable "node_max_size" {
  type    = number
  default = 3
}