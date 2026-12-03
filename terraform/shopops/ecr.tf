resource "aws_ecr_repository" "repos" {
  for_each = toset(var.ecr_repositories)

  name         = each.value
  force_delete = true

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = local.common_tags
}