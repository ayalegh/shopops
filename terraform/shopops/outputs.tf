output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.igw.id
}

output "public_route_table_id" {
  value = aws_route_table.public.id
}
output "ecr_registry" {
  value = "${local.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com"
}

output "ecr_repository_urls" {
  value = { for name, repo in aws_ecr_repository.repos : name => repo.repository_url }
}

output "eks_cluster_name" {
  value = aws_eks_cluster.main.name
}

output "dynamodb_tables" {
  value = {
    carts     = aws_dynamodb_table.carts.name
    incidents = aws_dynamodb_table.incidents.name
  }
}

output "reports_bucket" {
  value = aws_s3_bucket.reports.bucket
}