terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = ">= 2.0.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0.0"
    }
  }
}

provider "local" {}

locals {
  base_dir = path.module
}

resource "random_pet" "app" {
  length = 2
}

resource "local_file" "vpc" {
  content  = "VPC_NAME=${random_pet.app.id}\nREGION=${var.region}\n"
  filename = "${local.base_dir}/vpc.txt"
}

resource "local_file" "s3_bucket" {
  content  = "S3_BUCKET=webapp-data-${random_pet.app.id}\nENCRYPTION=on\n"
  filename = "${local.base_dir}/s3_bucket.txt"
}

resource "local_file" "rds" {
  content  = "RDS_INSTANCE=db-${random_pet.app.id}\nENGINE=postgres\nSIZE=small\n"
  filename = "${local.base_dir}/rds.txt"
}

resource "local_file" "instances" {
  count    = var.instance_count
  content  = templatefile("${path.module}/templates/instance.tpl", { index = count.index + 1, name = "web-${random_pet.app.id}-${count.index + 1}", type = var.instance_type })
  filename = "${local.base_dir}/instance-${count.index + 1}.txt"
}

resource "local_file" "load_balancer" {
  content = join("\n", [
    "LOAD_BALANCER=lb-${random_pet.app.id}",
    "TARGETS=${join(",", [for i in range(var.instance_count) : "web-${random_pet.app.id}-${i+1}"]) }",
    "PORT=80",
  ])
  filename = "${local.base_dir}/load_balancer.txt"
}

resource "local_file" "inventory" {
  content = join("\n", concat([
    "PROJECT=terraform-demo",
    "APP=${random_pet.app.id}",
    "REGION=${var.region}",
    "INSTANCES=${join(",", [for i in range(var.instance_count) : "web-${random_pet.app.id}-${i+1}"]) }"
  ]))
  filename = "${local.base_dir}/inventory.txt"
}

output "app_name" {
  value = random_pet.app.id
}

output "files_created" {
  value = [
    local_file.vpc.filename,
    local_file.s3_bucket.filename,
    local_file.rds.filename,
    local_file.load_balancer.filename,
  ]
}
